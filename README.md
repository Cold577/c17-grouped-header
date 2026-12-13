# C17 Grouped Header

[![Validate](https://github.com/Cold577/c17-grouped-header/actions/workflows/validate.yml/badge.svg)](https://github.com/Cold577/c17-grouped-header/actions/workflows/validate.yml)

Cold577 维护的 C17 控制中心顶部布局插件仓库。当前插件版本为
**1.6.25 / versionCode 48**，目标是 C17 API 2、`minimumHost` code261，
并记录 2.2.6 适配状态。

本仓库不是 C17 官方项目，也不代表任何设备厂商。插件是 API 2 SystemUI
扩展，启用后会在 SystemUI 进程内执行 Java/Android 代码；安装默认停用，
启用前请检查代码、来源和适用 ROM。

## 当前版本

| 项目 | 值 |
|---|---|
| 插件 ID | `local.c17.grouped-header` |
| 作者 | Cold577 |
| 版本 | 1.6.25 |
| versionCode | 48 |
| API | 2 |
| minimumHost | 261 |
| DEX SHA-256 | `701CA6BB2E5191CC2CBCC0AEFFD3412A64B4877A725EB74BEA37C23C77A1E8BD` |

版本元数据的唯一机器可读入口是 [`release.json`](release.json)。插件源码
位于 [`plugins/local.c17.grouped-header`](plugins/local.c17.grouped-header)，
DEX 反汇编源码位于 [`source/smali`](source/smali)。

## 仓库结构

```text
.
├─ .github/workflows/           CI 校验与标签发布
├─ plugins/local.c17.grouped-header/
│  ├─ plugin.json              C17 清单
│  ├─ main.js                  设置与描述入口
│  ├─ runtime.js               API 2 运行时入口
│  ├─ classes.dex              SystemUI 原生扩展
│  └─ README.md / CHANGELOG.md
├─ source/smali/               classes.dex 的 smali 源码
├─ tools/
│  ├─ build-plugin.ps1         Windows 本地构建
│  ├─ build-plugin.sh          Linux/macOS 本地构建
│  ├─ verify-release.ps1       Windows 发布校验
│  └─ DexTool.java             smali 汇编/反汇编入口
├─ vendor/c17-spec/pack.py     C17 固定版本打包校验器
├─ release.json                当前版本与哈希
└─ index.json                  C17 可订阅的仓库目录
```

`packages/`、`dist/`、`build/` 和 ZIP 产物均为生成文件，不提交 Git；
GitHub Release 工作流会按标签重新生成并上传。

## 本地构建

需要 Python 3.10+ 和 Node.js 20+。只有重建 `classes.dex` 时还需要 JDK 17
以及提供 smali/baksmali 类的 JAR（`REA_JADX_MCP_JAR`）。

### 只打包已提交 DEX

适用于没有 Java 汇编环境的机器：

```powershell
pwsh ./tools/build-plugin.ps1
```

### 从 smali 重建 DEX 并打包

```powershell
$env:JAVA_HOME = "C:\path\to\jdk-17"
$env:REA_JADX_MCP_JAR = "C:\path\to\jadx-headless-mcp-all.jar"
pwsh ./tools/build-plugin.ps1 -RebuildDex
```

构建脚本会依次执行结构校验、确定性打包和 ZIP 检查，并将产物写入 `dist/`。
脚本不会修改插件素材、布局或运行逻辑。

Linux/macOS：

```bash
./tools/build-plugin.sh
./tools/build-plugin.sh --rebuild-dex
```

## 校验

```powershell
pwsh ./tools/verify-release.ps1
```

校验内容包括：

- `main.js`、`runtime.js` 语法；
- `release.json` 与 `plugin.json` 的版本、ID、作者和 DEX 哈希一致；
- `pack.py standard`、`build`、`inspect` 全部通过；
- 生成 ZIP 的大小与 SHA-256 可复现；
- 若存在 `index.json`，目录中的版本、能力、大小和哈希与实际包一致。

CI 不重建 DEX，只校验仓库中已提交的 `classes.dex`，避免依赖未公开的
反汇编工具 JAR。需要更新原生代码时，在本地使用 `-RebuildDex` 重建，
确认 `release.json` 中的哈希后再提交。

## 发布流程

1. 更新 `plugin.json`、`main.js` 元数据、插件 `CHANGELOG.md` 和
   `release.json`，确保版本号与 DEX 哈希一致。
2. 本地运行 `verify-release.ps1`。
3. 提交并推送 `main`。
4. 创建与版本一致的标签，例如 `v1.6.25`，再推送标签。

```powershell
git tag v1.6.25
git push origin main --tags
```

标签工作流会构建 C17 插件包和源码包，生成 `.sha256`，创建 GitHub
Release，并把 `index.json` 与 `packages/` 发布到 `gh-pages` 分支。C17
可以订阅以下目录地址：

```text
https://raw.githubusercontent.com/Cold577/c17-grouped-header/gh-pages/index.json
```

首次使用前，请将上面的 `Cold577/c17-grouped-header` 替换成实际仓库地址。
如果仓库名不同，还要同步修改两个工作流中的 `gh-pages` 发布步骤和本 README
中的订阅地址。

## 手动推送

本仓库默认不包含远端信息。创建空 GitHub 仓库后执行：

```powershell
git remote add origin https://github.com/<你的账号>/<仓库名>.git
git push -u origin main
```

## 来源、许可与恢复

插件作者为 Cold577。第三方图标和 OEM 素材的权利归原权利人所有，
本仓库不为其新增授权；详见 [`NOTICE.md`](NOTICE.md) 和
[`LICENSE`](LICENSE)。

插件管理页提供手动恢复布局和防崩保护开关。出现兼容问题时，先停用插件，
再按插件 README 中的恢复步骤撤销受管覆盖；不要在没有备份的情况下直接
修改 SystemUI 系统文件。
