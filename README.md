# 牛排专家 · iOS 示例程序

一个纯 UI 的 iOS 示例 App（无网络、无后端、无实际功能），主打 **液态玻璃（Liquid Glass）** 视觉：
浮动玻璃导航栏、玻璃卡片、玻璃胶囊按钮、玻璃数据格、环形熟度选择器。

- Bundle ID：`com.niupaijun.niupaizhuanjia`
- 最低系统：iOS 17.0（iPhone 竖屏）
- 技术栈：SwiftUI，零第三方依赖
- 界面：深色底 + 彩色光斑 + 超薄材质玻璃，模拟 iOS 26/27 的液态玻璃质感

---

## 为什么你拿不到一个现成的 .ipa

编译 iOS 应用必须使用 **macOS + Xcode 的 iOS SDK**，Windows 上没有任何可用的交叉编译链。
所以这里给的是一个**完整、可直接编译的工程**，并且已经配好了云端自动打包——
你不用买 Mac，用 GitHub 的免费 macOS 机器点几下就能下载到 `.ipa`。

下面两条路选一条。

---

## 方案 A：GitHub 云端构建（推荐，不需要 Mac）

### 1. 建仓库

1. 打开 <https://github.com/new>
2. **Repository name** 填 `niupai-zhuanjia`
3. 选 **Public**（公开仓库的 macOS 构建时长完全免费）
4. 点 **Create repository**

### 2. 上传工程

1. 在新建的仓库页面点 **Add file → Upload files**
2. 把本文件夹 `NiuPaiZhuanJia-Project` **里面的所有内容**拖进去（不是拖文件夹本身）
   - 包括 `project.yml`、`NiuPaiZhuanJia/`、`.github/`、`.gitignore`
3. 底部点 **Commit changes**

> ⚠️ 关键检查：提交后看仓库根目录，确认存在
> `.github/workflows/build-ipa.yml` 这个文件（可以点开 `.github` 文件夹逐级查看）。
> 如果拖拽时被浏览器漏掉了隐藏文件夹，就手动补救：
> **Add file → Create new file**，文件名直接输入
> `.github/workflows/build-ipa.yml`（GitHub 会自动建目录），
> 然后把本工程里同名文件的全部内容粘进去并提交。

### 3. 等它编译

- 上传完成后，点仓库顶部的 **Actions** 标签
- 会自动出现一个叫 **Build Unsigned IPA** 的任务，正在转圈
- 如果没有自动跑：左侧点 **Build Unsigned IPA** → 右侧 **Run workflow** → 绿色按钮
- 如果页面提示 «Workflows aren't being run… / Enable them»，点 **I understand my workflows, go ahead and enable them**
- 新注册的 GitHub 账号需要先**验证邮箱**，否则 Actions 会被限制
- 大约 3–6 分钟，图标变成 ✅（首次构建要装 XcodeGen，会慢一点）

### 4. 下载 ipa

- 点进这次成功的运行记录
- 页面**最底部**的 **Artifacts** 区域，下载 `NiuPaiZhuanJia-ipa.zip`
- 解压后得到 `NiuPaiZhuanJia-unsigned.ipa`

> 这个 ipa 是**未签名**的，必须重签才能装。

### 5. 装到手机

1. 把 `.ipa` 传到手机（微信文件传输助手 / QQ / iCloud 云盘都行）
2. 用**全能签**导入这个 ipa，选你自己的证书签名
3. 安装完成后首次打开若提示「未受信任的开发者」：
   **设置 → 通用 → VPN 与设备管理 → 选中你的证书 → 信任**

---

## 方案 B：有 Mac 的话直接编

```bash
brew install xcodegen
cd NiuPaiZhuanJia-Project
xcodegen generate
open NiuPaiZhuanJia.xcodeproj
```

- **只装自己手机上看**：Xcode 顶部选你的 iPhone → 改一次 Signing Team（Apple ID 免费账号即可）→ `⌘R` 直接跑到手机（7 天有效期）
- **要导出 ipa**：`Product → Archive` → `Distribute App → Custom / Ad Hoc` → 导出，得到 `.ipa`

---

## 关于代码质量的一句实话

这套代码是在 Windows 上写的，**没有经过真机／Xcode 编译验证**（本机无 macOS）。
API 全部用的 iOS 17 起就稳定的写法，没用任何第三方库，逻辑上也不复杂，
但万一 Xcode 报错，把 Actions 里的红色报错日志发出来，改起来很快——
通常就是某个修饰符的名字或参数形式对不上。

---

## 工程结构

```
NiuPaiZhuanJia-Project/
├── project.yml                    XcodeGen 工程描述（生成 .xcodeproj）
├── .github/workflows/build-ipa.yml 云端自动编译 + 打包 ipa
└── NiuPaiZhuanJia/
    ├── NiuPaiZhuanJiaApp.swift    入口
    ├── Models.swift               熟度 / 部位 / 导航数据
    ├── Theme/
    │   ├── GlassKit.swift         液态玻璃组件库（核心）
    │   └── GlassBackdrop.swift    深色底 + 彩色光斑 + 噪点
    ├── Views/
    │   ├── RootView.swift         根视图 + 玻璃悬浮导航栏
    │   ├── HomeView.swift         首页：主推卡、熟度横滑、数据格、要点
    │   ├── DonenessView.swift     环形熟度图谱 + 肉色渐变条 + 温度表
    │   ├── SearView.swift         煎制台：大表盘、阶段切换、流程步骤
    │   ├── GuideView.swift        部位指南：可展开卡片
    │   └── ProfileView.swift      我的：头像、成就格、设置行
    └── Assets.xcassets/           AppIcon（1024）+ AccentColor
```

## 液态玻璃是怎么做的

`Theme/GlassKit.swift` 里的 `GlassSurface` 由四层叠加而成：

1. `.ultraThinMaterial` —— 负责真实背景虚化
2. 白色线性渐变 —— 玻璃本体的「厚度雾感」
3. 染色渐变 + `.plusLighter` —— 边缘彩色折射
4. 描边高光渐变 —— 玻璃边缘的那道亮线

再加双层阴影拉开层级。`GlassBackdrop` 在后面铺了 4 团彩色光斑，
因为**玻璃必须要有东西可折射才好看**——纯黑背景上的玻璃会变成一块灰板。

### 想换成 iOS 26+ 原生 Liquid Glass API

拿到 iOS 26 SDK 后，可以把 `GlassSurface` 的 body 换成系统 API（示例，仅供参考，需对应 SDK 版本）：

```swift
RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
    .fill(.clear)
    .glassEffect(.regular.tint(tint ?? .clear).interactive(), in: .rect(cornerRadius: cornerRadius))
```

真机上的原生玻璃还会有折射与自适应色温，观感比材质模拟更真实。
