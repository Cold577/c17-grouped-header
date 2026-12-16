var plugin = {
  "id": "local.c17.grouped-header",
  "name": "一键控制中心ios顶部布局还原",
  "version": "1.6.31",
  "versionCode": 54,
  "apiVersion": 2,
  "description": "控制中心顶部：单卡和双卡使用分档信号素材，首行保留蜂窝网络制式并追加 Wi-Fi 和 VPN；隐藏顶栏所有原生重叠残留；修复首次展开不绘制；勿扰使用月牙，响铃不显示，震动和静音使用各自图标；可单独定位圆形加号与电源菜单按钮，可切换宿主原生电池，并可自行关闭防崩保护。",
  "author": "Cold577",
  "capabilities": [
    "runtime"
  ],
  "runtime": {
    "entry": "runtime.js"
  },
  "features": [
    "runtime.java",
    "runtime.dex",
    "runtime.hooks",
    "runtime.status",
    "runtime.actions",
    "scope.systemui",
    "ui.groups",
    "ui.collapsible-groups",
    "ui.group-paths",
    "ui.management-groups"
  ],
  "scopes": [
    "com.android.systemui"
  ],
  "usage": "在说明页申请 SystemUI 作用域并按需重启；启用插件后，设置页调整控制中心布局、运营商、主副号文字、信号与网络图标大小及偏移，管理页查看状态或手动恢复。停用插件可撤销顶栏布局覆盖。启用防崩保护时，异常退出后会暂停布局，确认宿主稳定后可手动恢复；关闭后异常仍会写入系统日志，但不再主动暂停或恢复布局。插件使用 C17 API 2，不锁定宿主版本；私有 SystemUI 接口仍取决于实际 ROM。"
};
plugin.ui = [
  {
    "type": "switch",
    "key": "grouped",
    "title": "顶部双组布局",
    "default": true,
    "section": "features",
    "description": "只改变展开后的控制中心顶部布局。关闭后恢复系统布局。",
    "groupPath": [
      "布局设置"
    ]
  },
  {
    "type": "switch",
    "key": "dual_sim",
    "title": "双卡显示",
    "default": true,
    "section": "features",
    "description": "两条线路都已启用时分两行显示。只有一条线路时自动保持单行。",
    "groupPath": [
      "布局设置"
    ]
  },
  {
    "type": "switch",
    "key": "animate_header",
    "title": "图标过渡",
    "default": true,
    "section": "features",
    "description": "让网络图标随控制中心开合过渡；接管后的电池始终为白色。",
    "groupPath": [
      "布局设置"
    ]
  },
  {
    "type": "switch",
    "key": "battery_host",
    "title": "电池恢复为宿主样式",
    "default": false,
    "section": "features",
    "description": "开启后恢复系统原生电池；无法显示原生电池时尽量回退插件电池。关闭后使用插件白色电池。",
    "groupPath": [
      "布局设置"
    ]
  },
  {
    "type": "slider",
    "key": "transition_strength",
    "title": "过渡强度",
    "min": 0,
    "max": 100,
    "step": 5,
    "unit": "%",
    "default": 65,
    "section": "features",
    "description": "越高，占用的下拉行程越长。关闭图标过渡或设为 0% 时直接切换。",
    "groupPath": [
      "布局设置"
    ]
  },
  {
    "type": "slider",
    "key": "header_inset",
    "title": "顶部左右边距",
    "min": 0,
    "max": 32,
    "step": 1,
    "unit": "dp",
    "default": 8,
    "section": "features",
    "description": "在原有左右边界上等量内缩。0 dp 不增加边距；窄屏会限制实际内缩，避免挤压图标。",
    "groupPath": [
      "更多"
    ]
  },
  {
    "type": "switch",
    "key": "carrier_custom",
    "title": "卡 1 运营商自定义",
    "default": false,
    "section": "features",
    "description": "绑定 SIM 卡槽 1；切换数据卡后仍对应卡 1。",
    "groupPath": [
      "更多"
    ]
  },
  {
    "type": "input",
    "key": "carrier_text",
    "title": "卡 1 运营商文字",
    "default": "",
    "section": "features",
    "description": "留空隐藏该卡名称；无服务时仍显示线路状态。",
    "groupPath": [
      "更多"
    ]
  },
  {
    "type": "switch",
    "key": "carrier2_custom",
    "title": "卡 2 运营商自定义",
    "default": false,
    "section": "features",
    "description": "绑定 SIM 卡槽 2；切换数据卡后仍对应卡 2。",
    "groupPath": [
      "更多"
    ]
  },
  {
    "type": "input",
    "key": "carrier2_text",
    "title": "卡 2 运营商文字",
    "default": "",
    "section": "features",
    "description": "留空隐藏该卡名称；无服务时仍显示线路状态。",
    "groupPath": [
      "更多"
    ]
  },
  {
    "type": "input",
    "key": "slot1_label",
    "title": "主号标签文字",
    "default": "",
    "section": "features",
    "description": "替换“主号”文字；留空恢复默认。运营商文字仍由上面的卡 1 设置控制。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "input",
    "key": "slot2_label",
    "title": "副号标签文字",
    "default": "",
    "section": "features",
    "description": "替换“副号”文字；留空恢复默认。运营商文字仍由上面的卡 2 设置控制。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "group_scale",
    "title": "顶栏整组大小",
    "min": 50,
    "max": 150,
    "step": 5,
    "unit": "%",
    "default": 100,
    "section": "features",
    "description": "等比缩放顶栏整组，包括运营商、网络、电池、方向锁及第二排图标；顶部按钮单独设置。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "group_offset_y",
    "title": "顶栏整组上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下；整组一起移动，顶部按钮单独设置。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "mobile_scale",
    "title": "蜂窝信号大小",
    "min": 50,
    "max": 150,
    "step": 5,
    "unit": "%",
    "default": 100,
    "section": "features",
    "description": "只缩放蜂窝信号行，不影响 Wi-Fi、VPN、电池和方向锁。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "mobile_offset",
    "title": "蜂窝信号左右偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向左，正值向右；只移动蜂窝信号。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "mobile_offset_y",
    "title": "蜂窝信号上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下；只移动蜂窝信号。",
    "groupPath": [
       "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "wifi_scale",
    "title": "Wi-Fi 大小",
    "min": 50,
    "max": 150,
    "step": 5,
    "unit": "%",
    "default": 100,
    "section": "features",
    "description": "只缩放 Wi-Fi 图标。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "wifi_offset",
    "title": "Wi-Fi 左右偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向左，正值向右；VPN 会跟随 Wi-Fi 的实际宽度继续排列。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "wifi_offset_y",
    "title": "Wi-Fi 上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下；只移动 Wi-Fi 图标。",
    "groupPath": [
       "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "vpn_scale",
    "title": "VPN 大小",
    "min": 50,
    "max": 150,
    "step": 5,
    "unit": "%",
    "default": 100,
    "section": "features",
    "description": "只缩放 VPN 图标。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "vpn_offset",
    "title": "VPN 左右偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向左，正值向右；只移动 VPN。",
    "groupPath": [
      "控件布局"
    ]
  },
  {
    "type": "slider",
    "key": "vpn_offset_y",
    "title": "VPN 上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下；只移动 VPN 图标。",
    "groupPath": [
       "控件布局"
    ]
  },
  {
    "type": "status",
    "key": "wifi_spacing_status",
    "title": "顶部布局",
    "section": "management",
    "groupPath": [
      "运行状态"
    ]
  },
  {
    "type": "switch",
    "key": "crash_guard",
    "title": "启用防崩保护",
    "default": true,
    "section": "management",
    "description": "开启时异常回调会记录并暂停布局；关闭后仍记录异常，但不再主动暂停或恢复布局。",
    "groupPath": [
      "运行状态"
    ]
  },
  {
    "type": "action",
    "key": "refresh_status",
    "title": "刷新状态",
    "section": "management",
    "groupPath": [
      "运行状态"
    ]
  },
  {
    "type": "switch",
    "key": "button_edit",
    "title": "自定义加号按钮",
    "default": true,
    "section": "features",
    "description": "只在完全展开的控制中心显示；关闭后恢复原生入口。",
    "groupPath": [
      "顶部按钮"
    ]
  },
  {
    "type": "slider",
    "key": "button_edit_x",
    "title": "加号 · 左右偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向左，正值向右。边缘和网络行会限制实际位置。",
    "groupPath": [
      "顶部按钮"
    ]
  },
  {
    "type": "slider",
    "key": "button_edit_y",
    "title": "加号 · 上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下。边缘和网络行会限制实际位置。",
    "groupPath": [
      "顶部按钮"
    ]
  },
  {
    "type": "switch",
    "key": "button_power",
    "title": "自定义电源按钮",
    "default": true,
    "section": "features",
    "description": "只在完全展开的控制中心显示；关闭后恢复原生入口。",
    "groupPath": [
      "顶部按钮"
    ]
  },
  {
    "type": "slider",
    "key": "button_power_x",
    "title": "电源 · 左右偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向左，正值向右。边缘和网络行会限制实际位置。",
    "groupPath": [
      "顶部按钮"
    ]
  },
  {
    "type": "slider",
    "key": "button_power_y",
    "title": "电源 · 上下偏移",
    "min": -48,
    "max": 48,
    "step": 1,
    "unit": "dp",
    "default": 0,
    "section": "features",
    "description": "负值向上，正值向下。边缘和网络行会限制实际位置。",
    "groupPath": [
      "顶部按钮"
    ]
  }
];
plugin.ui.push({type:"action",key:"retry_layout",title:"手动恢复布局",section:"management",groupPath:["运行状态"],description:"仅在防崩保护暂停后使用。"});
plugin.ui.push({type:"action",key:"diagnose_header",title:"复制顶栏诊断信息",section:"management",groupPath:["运行状态"],description:"展开控制中心后返回这里点击，完整诊断会复制到剪贴板，可粘贴发送。"});
plugin.ui.push({type:"switch",key:"right_settings",title:"右上按钮打开设置",default:false,section:"features",groupPath:["顶部按钮"],description:"开启后点击右上按钮进入系统设置；关闭时打开系统电源菜单。"});
[
 ["mobile","蜂窝信号"],["wifi","Wi-Fi"],["vpn","VPN"],["battery","电池图标"],
 ["rotation","自动旋转"],["airplane","飞行模式"],["dnd","免打扰"],["notification_block","通知勿扰"],["silent","静音"],
 ["vibrate","震动"],["alarm","闹钟"],["nfc","NFC"],["location","定位"],
 ["bluetooth","蓝牙"],["display","连接显示器"],["performance","高性能"],["other","其他系统状态图标"]
].forEach(function(item){plugin.ui.push({type:"switch",key:"show_icon_"+item[0],title:"显示"+item[1],default:true,section:"features",groupPath:["图标显示"],description:"仅控制展开后的控制中心顶部。"});});
plugin.settings = {};
plugin.hooks = [];
C17.define(plugin);
