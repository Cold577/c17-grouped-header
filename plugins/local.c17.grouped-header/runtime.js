// This part must run before loading the extension DEX or registering any UI hook.
function HeaderStartupGuard(context) {
  var folder = new java.io.File(context.createDeviceProtectedStorageContext().getFilesDir(),
    "local.c17.grouped-header.1611.guard");
  if (!folder.isDirectory() && !folder.mkdirs() && !folder.isDirectory()) throw Error("storage");
  var file = new java.io.File(folder, "state.json");
  var record = new Packages.android.util.AtomicFile(file);
  var token = String(java.util.UUID.randomUUID());

  function read() {
    var backup = new java.io.File(folder, "state.json.bak");
    if (!file.exists() && !backup.exists()) {
      if (new java.io.File(folder, "state.json.new").exists()) throw Error("unfinished write");
      return {mode:"clean", owner:"", approved:""};
    }
    if (Math.max(file.length(), backup.length()) > 1024) throw Error("bad record");
    var state = JSON.parse(String(new java.lang.String(record.readFully(), "UTF-8")));
    if (!state || !/^(clean|active|paused)$/.test(state.mode) || typeof state.owner !== "string"
        || typeof state.approved !== "string" || (state.mode === "active" ? !/^[0-9a-f-]{36}$/.test(state.owner) : state.owner !== "")) throw Error("bad record");
    return state;
  }
  function transaction(change) {
    var gate = new java.io.RandomAccessFile(new java.io.File(folder, "io.lock"), "rw");
    try {
      var lock = gate.getChannel().tryLock();
      if (!lock) throw Error("busy");
      var state = read();
      var before = JSON.stringify(state);
      var result = change(state);
      var next = JSON.stringify(state);
      if (before !== next) {
        var stream = record.startWrite();
        try {
          stream.write(new java.lang.String(next).getBytes("UTF-8"));
          record.finishWrite(stream);
        } catch (error) { record.failWrite(stream); throw error; }
        if (String(new java.lang.String(record.readFully(), "UTF-8")) !== next) throw Error("unconfirmed write");
      }
      return result;
    } finally { gate.close(); } // Closing the channel also releases its lock, including on process death.
  }
  this.enter = function (manual) {
    return transaction(function (state) {
      var block = "";
      if (!manual && state.mode !== "clean") {
        // The explicit switch also permits retry after an unclean exit.
        block = "上次运行未正常结束";
        try {
          var setting = C17.state || {};
          if (setting.crash_guard === false || setting.guard_unclean_exit === false) block = "";
        } catch (ignored) {}
      }
      if (block) {
        state.mode = "paused";
        state.owner = "";
        return block;
      }
      state.mode = "active";
      state.owner = token;
      return "";
    });
  };
  this.end = function (clean) {
    transaction(function (state) {
      if (state.mode !== "active" || state.owner !== token) return;
      state.mode = clean ? "clean" : "paused";
      state.owner = "";
    });
  };
}

(function () {
  var guard, api, host;
  var active = false, closed = false, reason = "", lastMessage = null;
  function publish(message) {
    if (!closed && message !== lastMessage) {
      try {
        C17.publishStatus({wifi_spacing_status:message});
        lastMessage = message;
      } catch (ignored) {}
    }
    return message;
  }
  function status() {
    if (!active) return publish("布局已暂停 · " + reason);
    if (!guardDisabled() && String(api.guardFault.invoke(null, [])) === "true") return pause("布局或宿主回调自检失败");
    return publish(String(api.status.invoke(null, [])));
  }
  function guardDisabled() {
    try { return (C17.state || {}).crash_guard === false; } catch (ignored) { return false; }
  }
  function pause(message) {
    if (guardDisabled()) {
      try {
        Packages.android.util.Log.w("C17HeaderGuard", "Crash guard disabled: " + message);
      } catch (ignored) {}
      return publish("异常已记录 · 防崩保护已关闭 · " + message);
    }
    active = false;
    reason = message;
    if (guard) { try { guard.end(false); } catch (ignored) {} }
    if (api && api.stopForGuard) { try { api.stopForGuard.invoke(null, []); } catch (ignored) {} }
    return publish("布局已暂停 · " + reason);
  }
  function update(state) {
    if (!active) return;
    api.setCrashGuard.invoke(null, [java.lang.Boolean.valueOf(!state || state.crash_guard !== false)]);
    var inset = state && typeof state.header_inset === "number" && isFinite(state.header_inset)
      ? Math.round(Math.max(0, Math.min(32, state.header_inset))) : 8;
    api.setHeaderInset.invoke(null, [java.lang.Double.valueOf(inset)]);
    function offset(key) {
      var value = state && state[key];
      return java.lang.Integer.valueOf(typeof value === "number" && isFinite(value)
        ? Math.round(Math.max(-48, Math.min(48, value))) : 0);
    }
    api.configureHeaderButtons.invoke(null, [
      java.lang.Boolean.valueOf(!state || state.button_edit !== false),
      java.lang.Boolean.valueOf(!state || state.button_power !== false),
      offset("button_edit_x"), offset("button_edit_y"),
      offset("button_power_x"), offset("button_power_y")
    ]);
    api.setSlotCarriers.invoke(null, [
      java.lang.Boolean.valueOf(!!state && state.carrier_custom === true),
      new java.lang.String(state && state.carrier_text != null ? String(state.carrier_text) : ""),
      java.lang.Boolean.valueOf(!!state && state.carrier2_custom === true),
      new java.lang.String(state && state.carrier2_text != null ? String(state.carrier2_text) : "")
    ]);
    api.setSlotLabels.invoke(null, [
      new java.lang.String(state && state.slot1_label != null ? String(state.slot1_label) : ""),
      new java.lang.String(state && state.slot2_label != null ? String(state.slot2_label) : "")
    ]);
    function scaled(key) {
      var value = state && state[key];
      var percent = typeof value === "number" && isFinite(value) ? value : 100;
      return java.lang.Float.valueOf(Math.max(0.5, Math.min(1.5, percent / 100)));
    }
    function shifted(key) {
      var value = state && state[key];
      return java.lang.Float.valueOf(typeof value === "number" && isFinite(value)
        ? Math.max(-48, Math.min(48, value)) : 0);
    }
    api.setGroupTransform.invoke(null, [scaled("group_scale"), shifted("group_offset_y")]);
    api.setControlLayout.invoke(null, [
      scaled("mobile_scale"), shifted("mobile_offset"), shifted("mobile_offset_y"),
      scaled("wifi_scale"), shifted("wifi_offset"), shifted("wifi_offset_y"),
      scaled("vpn_scale"), shifted("vpn_offset"), shifted("vpn_offset_y")
    ]);
    var iconNames = ["mobile","wifi","vpn","battery","rotation","airplane","dnd","notification_block","silent","vibrate","alarm","nfc","location","bluetooth","display","performance","other"];
    var hidden = iconNames.filter(function(name){return state && state["show_icon_"+name] === false;});
    api.setIconOptions.invoke(null, [new java.lang.String(hidden.join(","))]);
    api.setBatteryHost.invoke(null, [java.lang.Boolean.valueOf(!!state && state.battery_host === true)]);
    api.setRightAction.invoke(null, [java.lang.Boolean.valueOf(!!state && state.right_settings === true)]);
    api.update.invoke(null, [
      java.lang.Boolean.valueOf(true),
      java.lang.Double.valueOf(2.6),
      java.lang.Double.valueOf(0.9),
      java.lang.Boolean.valueOf(true),
      java.lang.Double.valueOf(2),
      java.lang.Boolean.valueOf(!state || state.grouped !== false),
      java.lang.Boolean.valueOf(!!state && state.carrier_custom === true),
      new java.lang.String(state && state.carrier_text != null ? String(state.carrier_text) : ""),
      java.lang.Boolean.valueOf(!state || state.animate_header !== false),
      java.lang.Double.valueOf(state && typeof state.transition_strength === "number"
        ? state.transition_strength : 65),
      java.lang.Boolean.valueOf(!state || state.dual_sim !== false)
    ]);
  }
  function bind(target) {
    if (!active) return;
    api.bind.invoke(null, [target, host]);
    return status();
  }
  function arm(manual) {
    try {
      guard = new HeaderStartupGuard(C17.context);
      reason = guard.enter(manual);
    } catch (error) { reason = "无法保存保护记录"; }
    return !reason;
  }
  function loadLayout() {
    try {
      var loader = C17.loadDex("classes.dex");
      var entry = C17.findClass("local.c17.groupedheader.WifiSpacing", loader);
      var methods = entry.getDeclaredMethods();
      api = {};
      for (var i = 0; i < methods.length; i++) api[String(methods[i].getName())] = methods[i];
      var hostType = C17.findClass("local.c17.groupedheader.WifiSpacing$Host", loader);
      host = C17.proxy(hostType, {
        hook: function (site, callback) { return C17.hookJava(site, callback, false); }
      }, true);
      active = true;
      update(C17.state || {});
      C17.onStateChanged(function (value) { try { update(value); } catch (error) { pause("配置应用失败"); } });
      C17.onClassLoader(function (target) { try { bind(target); } catch (error) { pause("宿主接口加载失败"); } });
      bind(C17.context.getClassLoader());
      return status();
    } catch (error) { return pause("布局初始化失败"); }
  }
  try {
    if (String(Packages.android.app.Application.getProcessName()) !== "com.android.systemui") return;
    var allowed = arm(false);
    C17.onCleanup(function () {
      closed = true;
      if (active) {
        active = false;
        try {
          var stopped = guardDisabled() || String(api.stopForGuard.invoke(null, [])) === "true";
          guard.end(stopped);
        } catch (ignored) {}
      }
      host = api = guard = null;
    });
    C17.onAction("refresh_status", function () {
      try { return {message:status()}; } catch (error) { return {message:pause("状态检查失败")}; }
    });
    C17.onAction("diagnose_header", function () {
      try {
        var text = active && api && api.diagnostics ? String(api.diagnostics.invoke(null, [])) : "布局尚未运行 · " + reason;
        var clipboard = C17.context.getSystemService("clipboard");
        if (!clipboard) return {message:"无法访问剪贴板，请查看系统日志 C17HeaderDiag"};
        clipboard.setPrimaryClip(Packages.android.content.ClipData.newPlainText("C17 顶栏诊断", new java.lang.String(text)));
        return {message:"完整诊断已复制，请粘贴发送"};
      } catch (error) { return {message:"复制失败，请查看系统日志 C17HeaderDiag"}; }
    });
    C17.onAction("retry_layout", function () {
      if (closed) return {message:"扩展已停用"};
      if (active) return {message:status()};
      if (api) return {message:publish("布局已暂停 · 请关闭再开启本扩展，然后点「手动恢复布局」")};
      return {message:arm(true) ? loadLayout() : status()};
    });
    if (allowed) loadLayout(); else status();
  } catch (error) { pause("宿主管理接口无法使用"); }
}());



