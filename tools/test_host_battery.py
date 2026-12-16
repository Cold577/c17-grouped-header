"""Exercise the actual battery-selection smali with small Android view-tree fakes.

This does not replace a SystemUI/device test.  It checks the branch and opacity
decisions that previously hid the native battery even with the switch enabled.
"""

from pathlib import Path
import os
import re
import struct
import unittest


SOURCE_DIR = Path(os.environ.get("C17_TEST_SMALI_DIR", Path(__file__).resolve().parents[1] /
                                 "source/smali/local/c17/groupedheader"))
SOURCE = SOURCE_DIR / "PanelGroups.smali"
STRIP = SOURCE.with_name("PanelGroups$Strip.smali")


class View:
    def __init__(self, name, *children, shown=True):
        self.name, self.children, self.parent, self.shown = name, [], None, shown
        self.transition_alpha = 1.0
        self.alpha = 1.0
        self.visibility = 0
        for child in children:
            self.add(child)

    def add(self, child):
        child.parent = self
        self.children.append(child)
        return child

    def find(self, name):
        if self.name == name:
            return self
        for child in self.children:
            found = child.find(name)
            if found is not None:
                return found
        return None

    def __repr__(self):
        return self.name


class ViewGroup(View):
    pass


class BatteryTransform:
    def __init__(self):
        self.view = None

    def apply(self, view, *_):
        self.view = view

    def restore(self):
        self.view = None


class Opacity:
    def __init__(self):
        self.stock = self.applied = 1.0


class Iterator:
    def __init__(self, values):
        self.values = list(values)
        self.index = 0

    def hasNext(self):
        return self.index < len(self.values)

    def next(self):
        value = self.values[self.index]
        self.index += 1
        return value


class Machine:
    def __init__(self):
        self.methods = {}
        lines = SOURCE.read_text(encoding="utf-8").splitlines()
        i = 0
        while i < len(lines):
            if not lines[i].startswith(".method "):
                i += 1
                continue
            declaration = lines[i]
            name = re.search(r"([^\s(]+)\(", declaration).group(1)
            signature = declaration.split("(", 1)[1].split(")", 1)[0]
            params = re.findall(r"\[*L[^;]+;|\[*[ZBCSIFJD]", signature)
            parameter_count = 1 + sum(2 if p in ("J", "D") else 1 for p in params)
            body = []
            register_count = None
            i += 1
            while i < len(lines) and not lines[i].startswith(".end method"):
                line = lines[i].strip()
                if line.startswith(".registers "):
                    register_count = int(line.split()[1])
                if line and not line.startswith((".", "#")):
                    body.append(line.split("    #", 1)[0].strip())
                i += 1
            self.methods[name] = (body, register_count, parameter_count)
            i += 1
        self.fields = {"wantedOpacity": {}, "opacity": {}, "hostBatteryTransform": BatteryTransform()}
        self.statics = {"hostBattery": False, "hostBatteryActive": False,
                        "groupScale": 1.0, "groupOffsetYDp": 0.0}

    def call(self, name, *args):
        code, register_count, parameter_count = self.methods[name]
        labels = {line[1:]: i for i, line in enumerate(code) if line.startswith(":")}
        def canonical(reg):
            if re.fullmatch(r"p\d+", reg):
                return f"v{register_count - parameter_count + int(reg[1:])}"
            return reg
        registers = {canonical(f"p{i}"): arg for i, arg in enumerate((self,) + args)}
        result = None
        pc = 0
        steps = 0
        while pc < len(code):
            line = code[pc]
            pc += 1
            steps += 1
            if steps > 20000:
                raise AssertionError(f"loop in {name}")
            if line.startswith(":"):
                continue
            op, _, rest = line.partition(" ")
            parts = [p.strip() for p in rest.split(",")]
            get = lambda reg: registers.get(canonical(reg))
            if op.startswith("const-string"):
                registers[canonical(parts[0])] = re.match(r'"(.*)"', ",".join(parts[1:])).group(1)
            elif op.startswith("const"):
                value = int(parts[1], 0)
                if op == "const/high16" and value == 0x3f800000:
                    value = struct.unpack("!f", struct.pack("!I", value))[0]
                registers[canonical(parts[0])] = value
            elif op.startswith("move-result"):
                registers[canonical(parts[0])] = result
            elif op.startswith("move"):
                registers[canonical(parts[0])] = get(parts[1])
            elif op.startswith("sget"):
                registers[canonical(parts[0])] = self.statics[parts[1].split("->")[1].split(":")[0]]
            elif op.startswith("sput"):
                self.statics[parts[1].split("->")[1].split(":")[0]] = get(parts[0])
            elif op == "iget-object":
                owner = get(parts[1])
                field = parts[2].split("->")[1].split(":")[0]
                registers[canonical(parts[0])] = owner.fields[field]
            elif op == "iget":
                field = parts[2].split("->")[1].split(":")[0]
                registers[canonical(parts[0])] = getattr(get(parts[1]), field)
            elif op == "iput":
                field = parts[2].split("->")[1].split(":")[0]
                setattr(get(parts[1]), field, get(parts[0]))
            elif op == "new-instance":
                if parts[1] == "Ljava/util/ArrayList;": value = []
                elif parts[1] == "Llocal/c17/groupedheader/PanelGroups$Opacity;": value = Opacity()
                else: raise AssertionError((name, line))
                registers[canonical(parts[0])] = value
            elif op == "instance-of":
                expected = parts[2]
                cls = ViewGroup if expected == "Landroid/view/ViewGroup;" else View
                registers[canonical(parts[0])] = isinstance(get(parts[1]), cls)
            elif op == "check-cast":
                pass
            elif op.startswith("if-"):
                label = parts[-1][1:]
                a = get(parts[0])
                b = get(parts[1]) if len(parts) == 3 and not op.endswith("z") else 0
                if op in ("if-eqz", "if-nez"):
                    equal = a is None or a is False or a == 0
                    take = equal if op == "if-eqz" else not equal
                elif op in ("if-eq", "if-ne"):
                    equal = a is b or a == b
                    take = equal if op == "if-eq" else not equal
                elif op == "if-ge":
                    take = a >= b
                elif op == "if-lez":
                    take = a <= 0
                else:
                    raise AssertionError((name, line))
                if take:
                    pc = labels[label]
            elif op.startswith("goto"):
                pc = labels[rest[1:]]
            elif op == "add-int/lit8":
                registers[canonical(parts[0])] = get(parts[1]) + int(parts[2], 0)
            elif op in ("cmpl-float", "cmpg-float"):
                a, b = get(parts[1]), get(parts[2])
                registers[canonical(parts[0])] = (a > b) - (a < b)
            elif op == "mul-float/2addr":
                registers[canonical(parts[0])] = get(parts[0]) * get(parts[1])
            elif op.startswith("invoke-"):
                match = re.match(r"\{([^}]*)\}, (L[^;]+;)->([^\(]+)\((.*)", rest)
                if not match:
                    raise AssertionError((name, line))
                regs, owner, method, _ = match.groups()
                argv = [get(r.strip()) for r in regs.split(",") if r.strip()]
                if owner == "Llocal/c17/groupedheader/PanelGroups;":
                    result = self.call(method, *argv[1:])
                elif owner == "Llocal/c17/groupedheader/WifiSpacing;" and method == "find":
                    if argv[0] is None:
                        raise AssertionError("find called with null view")
                    result = argv[0].find(argv[1])
                elif owner == "Ljava/lang/Float;" and method == "valueOf":
                    result = float(argv[0])
                elif owner == "Ljava/lang/Float;" and method == "floatValue":
                    result = argv[0]
                elif owner == "Ljava/util/ArrayList;" and method == "<init>":
                    argv[0].extend(argv[1])
                elif owner == "Ljava/util/ArrayList;" and method == "iterator":
                    result = Iterator(argv[0])
                elif owner == "Ljava/util/Set;" and method == "iterator":
                    result = Iterator(argv[0])
                elif owner == "Ljava/util/Iterator;":
                    result = getattr(argv[0], method)()
                elif owner == "Ljava/util/Map$Entry;":
                    result = argv[0][0 if method == "getKey" else 1]
                elif owner == "Llocal/c17/groupedheader/PanelGroups$Opacity;" and method == "<init>":
                    argv[0].stock = argv[0].applied = argv[1]
                elif owner.startswith("Ljava/util/Map"):
                    obj, *v = argv
                    if method == "put":
                        result = obj.get(v[0]); obj[v[0]] = v[1]
                    elif method == "remove":
                        result = obj.pop(v[0], None)
                    elif method == "containsKey":
                        result = v[0] in obj
                    elif method == "get":
                        result = obj.get(v[0])
                    elif method == "keySet":
                        result = list(obj.keys())
                    elif method == "entrySet":
                        result = list(obj.items())
                    elif method == "clear":
                        obj.clear(); result = None
                    else:
                        raise AssertionError((name, line))
                elif owner == "Llocal/c17/groupedheader/NativeBatteryTransform;":
                    result = getattr(argv[0], method)(*argv[1:])
                elif owner in ("Landroid/view/View;", "Landroid/view/ViewGroup;", "Landroid/widget/LinearLayout;"):
                    obj = argv[0]
                    if method == "getParent": result = obj.parent
                    elif method == "getRootView":
                        result = obj
                        while result.parent is not None: result = result.parent
                    elif method == "getChildCount": result = len(obj.children)
                    elif method == "getChildAt": result = obj.children[argv[1]]
                    elif method == "isShown": result = obj.shown
                    elif method in ("getWidth", "getHeight"): result = 40
                    elif method == "getTransitionAlpha": result = obj.transition_alpha
                    elif method == "getAlpha": result = obj.alpha
                    elif method == "getVisibility": result = obj.visibility
                    elif method == "setTransitionAlpha": obj.transition_alpha = argv[1]
                    else: raise AssertionError((name, line))
                else:
                    raise AssertionError((name, line))
            elif op == "return-void":
                return None
            elif op.startswith("return"):
                return get(parts[0])
            else:
                raise AssertionError((name, line))


class HostBatteryTests(unittest.TestCase):
    def make_tree(self, inside_status):
        content = View("battery_content")
        battery = ViewGroup("batteryRemainingIcon", content)
        nfc = View("native_nfc")
        mobile = View("native_mobile")
        if inside_status:
            branch = ViewGroup("battery_branch", battery, mobile)
            status = ViewGroup("statusIcons", branch, nfc)
            quick = ViewGroup("quick_qs_status_icons", status)
        else:
            status = ViewGroup("statusIcons", nfc, mobile)
            quick = ViewGroup("quick_qs_status_icons", status, battery)
            branch = None
        header = ViewGroup("header", quick, View("qs_clock_container"), View("qs_carrier_text"))
        root = ViewGroup("root", header, View("separateqs_fake_status_layout"))
        return root, header, status, battery, content, nfc, mobile, branch

    def test_switch_on_keeps_nested_battery_and_hides_other_status_icons(self):
        _, header, status, battery, content, nfc, mobile, branch = self.make_tree(True)
        m = Machine()
        m.statics["hostBattery"] = True
        m.fields["wantedOpacity"].update({battery: 0.0, content: 0.0})
        m.call("hideNativeOverlaps", header)
        wanted = m.fields["wantedOpacity"]
        self.assertTrue(m.statics["hostBatteryActive"])
        self.assertNotIn(status, wanted)
        self.assertEqual(wanted.get(branch), 1.0)
        self.assertNotIn(battery, wanted)
        self.assertNotIn(content, wanted)
        self.assertEqual(wanted.get(nfc), 0.0)
        self.assertEqual(wanted.get(mobile), 0.0)

    def test_switch_on_keeps_sibling_battery_and_hides_status_container(self):
        _, header, status, battery, content, *_ = self.make_tree(False)
        m = Machine()
        m.statics["hostBattery"] = True
        m.fields["wantedOpacity"].update({battery: 0.0, content: 0.0})
        m.call("hideNativeOverlaps", header)
        self.assertTrue(m.statics["hostBatteryActive"])
        self.assertEqual(m.fields["wantedOpacity"].get(status), 0.0)
        self.assertNotIn(battery, m.fields["wantedOpacity"])
        self.assertNotIn(content, m.fields["wantedOpacity"])

    def test_switch_off_keeps_plugin_battery_and_hides_native(self):
        _, header, status, battery, *_ = self.make_tree(False)
        m = Machine()
        m.fields["wantedOpacity"][battery] = 0.0
        m.call("hideNativeOverlaps", header)
        self.assertFalse(m.statics["hostBatteryActive"])
        self.assertEqual(m.fields["wantedOpacity"][battery], 0.0)
        self.assertEqual(m.fields["wantedOpacity"][status], 0.0)

    def test_missing_battery_does_not_mark_host_active(self):
        status = ViewGroup("statusIcons", View("native_nfc"))
        header = ViewGroup("header", ViewGroup("quick_qs_status_icons", status))
        m = Machine()
        m.statics["hostBattery"] = True
        m.call("hideNativeOverlaps", header)
        self.assertFalse(m.statics["hostBatteryActive"])
        self.assertEqual(m.fields["wantedOpacity"].get(status), 0.0)

    def test_real_opacity_updates_survive_on_off_switch(self):
        _, header, status, battery, content, nfc, mobile, _ = self.make_tree(True)
        m = Machine()
        m.fields["wantedOpacity"][battery] = 0.0
        m.call("hideNativeOverlaps", header)
        m.call("updateOpacity")
        self.assertEqual(battery.transition_alpha, 0.0)
        self.assertEqual(status.transition_alpha, 0.0)

        m.statics["hostBattery"] = True
        m.fields["wantedOpacity"][battery] = 0.0
        m.call("hideNativeOverlaps", header)
        m.call("updateOpacity")
        self.assertTrue(m.statics["hostBatteryActive"])
        self.assertEqual(battery.transition_alpha, 1.0)
        self.assertEqual(content.transition_alpha, 1.0)
        self.assertEqual(status.transition_alpha, 1.0)
        self.assertEqual(nfc.transition_alpha, 0.0)
        self.assertEqual(mobile.transition_alpha, 0.0)

        m.statics["hostBattery"] = False
        m.fields["wantedOpacity"][battery] = 0.0
        m.call("hideNativeOverlaps", header)
        m.call("updateOpacity")
        self.assertFalse(m.statics["hostBatteryActive"])
        self.assertEqual(battery.transition_alpha, 0.0)
        self.assertEqual(status.transition_alpha, 0.0)
        self.assertIsNone(m.fields["hostBatteryTransform"].view)

    def test_host_with_original_zero_alpha_falls_back(self):
        _, header, status, battery, *_ = self.make_tree(False)
        battery.transition_alpha = 0.0
        m = Machine()
        m.statics["hostBattery"] = True
        m.fields["wantedOpacity"][battery] = 0.0
        m.call("hideNativeOverlaps", header)
        self.assertFalse(m.statics["hostBatteryActive"])
        self.assertEqual(m.fields["wantedOpacity"][battery], 0.0)
        self.assertEqual(m.fields["wantedOpacity"][status], 0.0)

    def test_draw_battery_gate_truth_table(self):
        text = STRIP.read_text(encoding="utf-8")
        body = text.split(".method private drawBattery(", 1)[1].split("\n", 1)[1].split(".end method", 1)[0]
        code = [line.strip() for line in body.splitlines() if line.strip()
                and not line.strip().startswith((".", "#"))]
        labels = {line[1:]: i for i, line in enumerate(code) if line.startswith(":")}

        def reaches_draw(host, active, sample):
            regs = {"p2": sample}
            pc = 0
            for _ in range(50):
                line = code[pc]
                pc += 1
                if line == "move-object/from16 v0, p0": return True
                if line.startswith(":"): continue
                op, _, rest = line.partition(" ")
                parts = [part.strip() for part in rest.split(",")]
                if op == "sget-boolean":
                    regs[parts[0]] = host if "->hostBattery:Z" in line else active
                elif op == "move-object/from16":
                    regs[parts[0]] = regs[parts[1]]
                elif op == "iget-object":
                    regs[parts[0]] = regs[parts[1]]
                elif op in ("if-eqz", "if-nez"):
                    empty = not regs[parts[0]]
                    if empty == (op == "if-eqz"): pc = labels[parts[1][1:]]
                elif op == "goto":
                    pc = labels[rest[1:]]
                elif op == "return-void":
                    return False
                else:
                    raise AssertionError(line)
            raise AssertionError("battery gate did not terminate")

        for host, active, sample, expected in [
            (False, False, True, True), (False, True, True, True),
            (True, False, True, True), (True, True, True, False),
            (False, False, False, False), (True, False, False, False),
            (True, True, False, False),
        ]:
            with self.subTest(host=host, active=active, sample=sample):
                self.assertEqual(reaches_draw(host, active, sample), expected)

    def test_group_transform_uses_equal_xy_scale_and_density_adjusted_offset(self):
        text = STRIP.read_text(encoding="utf-8")
        body = text.split(".method private applyGroupTransform(", 1)[1].split("\n", 1)[1].split(".end method", 1)[0]
        code = [line.strip().split("    #", 1)[0] for line in body.splitlines()
                if line.strip() and not line.strip().startswith((".", "#", ":"))]
        frame = {"right": 100.0, "scale": 2.0, "center": 20.0}
        metrics = {"density": 3.0}

        def run(scale, offset):
            strip, result = {}, None
            registers = {"p0": strip, "p1": frame}
            statics = {"groupScale": scale, "groupOffsetYDp": offset}
            for line in code:
                op, _, rest = line.partition(" ")
                parts = [part.strip() for part in rest.split(",")]
                if op == "iget":
                    field = parts[2].split("->")[1].split(":")[0]
                    registers[parts[0]] = registers[parts[1]][field]
                elif op == "const/high16":
                    registers[parts[0]] = struct.unpack("!f", struct.pack("!I", int(parts[1], 0)))[0]
                elif op == "sget":
                    field = parts[1].split("->")[1].split(":")[0]
                    registers[parts[0]] = statics[field]
                elif op == "mul-float/2addr":
                    registers[parts[0]] *= registers[parts[1]]
                elif op == "sub-float/2addr":
                    registers[parts[0]] -= registers[parts[1]]
                elif op == "move-result-object":
                    registers[parts[0]] = result
                elif op == "invoke-virtual":
                    match = re.match(r"\{([^}]*)\}, L[^;]+;->([^\(]+)\(", rest)
                    args = [registers[r.strip()] for r in match.group(1).split(",")]
                    method = match.group(2)
                    if method in ("getResources", "getDisplayMetrics"): result = metrics
                    elif method.startswith("set"): args[0][method] = args[1]
                    else: raise AssertionError(line)
                elif op == "return-void":
                    return strip
                else:
                    raise AssertionError(line)
            raise AssertionError("group transform did not return")

        for scale, offset in [(0.5, 48), (1.0, 0), (1.5, -12)]:
            with self.subTest(scale=scale, offset=offset):
                view = run(scale, offset)
                self.assertEqual(view["setScaleX"], scale)
                self.assertEqual(view["setScaleY"], scale)
                self.assertEqual(view["setTranslationY"], offset * 3)
                self.assertEqual(view["setPivotX"], 52)
                self.assertEqual(view["setPivotY"], 20)


if __name__ == "__main__":
    unittest.main(verbosity=2)
