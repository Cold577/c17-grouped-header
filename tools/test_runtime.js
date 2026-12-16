// Exercise declared C17 controls and runtime state updates without a phone.
const fs = require("fs");
const path = require("path");
const vm = require("vm");
const assert = require("assert");

const root = path.resolve(__dirname, "..");
const pluginDir = path.join(root, "plugins", "local.c17.grouped-header");
let descriptor;
vm.runInNewContext(fs.readFileSync(path.join(pluginDir, "main.js"), "utf8"), {
  C17: {define(value) { descriptor = value; }}
});
const control = key => descriptor.ui.find(item => item.key === key);
assert.strictEqual(control("battery_host").default, false);
assert.strictEqual(control("group_scale").default, 100);
assert.strictEqual(control("group_offset_y").default, 0);
assert.deepStrictEqual([control("group_scale").min, control("group_scale").max], [50, 150]);
assert.deepStrictEqual([control("group_offset_y").min, control("group_offset_y").max], [-48, 48]);

const calls = {};
const names = ["setCrashGuard", "setHeaderInset", "configureHeaderButtons", "setSlotCarriers",
  "setSlotLabels", "setGroupTransform", "setControlLayout", "setIconOptions", "setBatteryHost",
  "setRightAction", "update", "bind", "status", "guardFault", "stopForGuard", "diagnostics"];
const methods = names.map(name => ({
  getName() { return name; },
  invoke(_target, args) {
    (calls[name] ||= []).push(Array.from(args));
    return name === "status" ? "运行中" : name === "guardFault" ? false : true;
  }
}));
let stateChanged;
const C17 = {
  state: {battery_host: true, group_scale: 125, group_offset_y: -12},
  context: {getClassLoader() { return {}; }},
  publishStatus() {},
  loadDex() { return {}; },
  findClass(name) { return name.endsWith("$Host") ? {} : {getDeclaredMethods() { return methods; }}; },
  proxy() { return {}; },
  onStateChanged(callback) { stateChanged = callback; },
  onClassLoader() {},
  onCleanup() {},
  onAction() {}
};
function NativeString(value) { return String(value); }
const boxed = {valueOf(value) { return value; }};
const context = {
  C17,
  HeaderStartupGuard: function() { this.enter = () => ""; this.end = () => {}; },
  java: {lang: {Boolean: boxed, Double: boxed, Integer: boxed, Float: boxed, String: NativeString}},
  Packages: {android: {app: {Application: {getProcessName() { return "com.android.systemui"; }}}}}
};
const runtime = fs.readFileSync(path.join(pluginDir, "runtime.js"), "utf8");
vm.runInNewContext(runtime.slice(runtime.indexOf("\n(function () {")), context);
assert.strictEqual(typeof stateChanged, "function");
assert.deepStrictEqual(calls.setGroupTransform.at(-1), [1.25, -12]);
assert.deepStrictEqual(calls.setBatteryHost.at(-1), [true]);
stateChanged({battery_host: false, group_scale: 50, group_offset_y: 48});
assert.deepStrictEqual(calls.setGroupTransform.at(-1), [0.5, 48]);
assert.deepStrictEqual(calls.setBatteryHost.at(-1), [false]);
stateChanged({battery_host: true, group_scale: 999, group_offset_y: -999});
assert.deepStrictEqual(calls.setGroupTransform.at(-1), [1.5, -48]);
assert.deepStrictEqual(calls.setBatteryHost.at(-1), [true]);
stateChanged({});
assert.deepStrictEqual(calls.setGroupTransform.at(-1), [1, 0]);
assert.deepStrictEqual(calls.setBatteryHost.at(-1), [false]);
console.log("C17 runtime: controls, switch, bounds, and defaults passed");
