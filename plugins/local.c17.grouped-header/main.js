var plugin = {
  "id": "local.c17.grouped-header",
  "name": "一键控制中心ios顶部布局还原",
  "version": "1.6.26",
  "versionCode": 49,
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
  "minimumHost": 261,
  "usage": "在说明页申请 SystemUI 作用域并按需重启；启用插件后，设置页调整控制中心布局、运营商及图标显示，管理页查看状态或手动恢复。停用插件可撤销顶栏布局覆盖。启用防崩保护时，异常退出后会暂停布局，确认宿主稳定后可手动恢复；关闭后异常仍会写入系统日志，但不再主动暂停或恢复布局。此包声明 C17 2.1.0_beta.008 / code261 起的详情页与管理分类能力；C17 2.2.6 的设备实际接口仍以运行结果为准。"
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
    "description": "开启后隐藏插件电池和百分比并恢复系统原生电池；关闭后继续使用插件白色电池。",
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


