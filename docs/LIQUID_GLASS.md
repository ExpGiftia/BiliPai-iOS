# 液态玻璃：Android 参考与 iOS 映射

2026-12-20 对照官方 Android BiliPai（`jay3-yy/BiliPai` main）的源码，整理 iOS 版能真实生效的设置。

## Android 的设置逻辑

- `core/store/SettingsModels.kt` 的 `LiquidGlassAdvancedSettings` 有 7 个字段：
  - `progressiveBlurRadius` 0.40、`progressiveBlurExtent` 1.0、`progressiveBlurCurve` 0.55
  - `contentReadability` 0.62、`chromaticAberration` 0.56、`contentDistortion` 0.45
  - `preset`: 清晰 / 均衡 / 棱镜 / 自定 / 经典磨砂
- `feature/home/components/LiquidGlassTuning.kt` 把材质进度（通透 → 磨砂）与上述高级设置解析成
  `surfaceAlpha`、`whiteOverlayAlpha`、`saturation`、`refractionAmount`、
  `indicatorTintAlpha`、`contentReadabilityScrimAlpha` 等渲染参数。透明度和清晰度不是单一开关。
- `feature/settings/LiquidGlassLivePreview.kt` 的界面：一条「液态玻璃质感」主滑杆（0–100%），
  6 条高级参数滑杆，以及图标文字颜色（固定主题色 / 随背景调整）、弹窗调色板、动效风格、保存预设。
- `design-system/.../AppLiquidGlassSettings.kt` 有 8 个独立场景位：
  底栏 Dock、首页顶栏、首页搜索框、评论输入栏、页面与通用控件、播放器控件、菜单与弹窗、悬浮播放条。
- `LiquidGlassSettingsStore.kt` 还保存可读性模式、Dock/弹窗动效风格、弹窗色彩底和渐进模糊渲染器。

## iOS 已实现（本分支）

- 外观设置 → 界面预设：液态玻璃 / 系统默认（默认液态玻璃）。
- 「液态玻璃自定义」页：
  - `glassTransparency` 20–100%（默认 65%）：通过 `Glass.tint(Color(uiColor: .systemBackground).opacity(1 - transparency))`
    调节玻璃底色的着色浓度；100% 更通透，20% 更厚实。
  - `glassReadability` 0–100%（默认 62%）：为玻璃内容增加文字阴影。
  - 三个场景开关：`glassSearch`（首页搜索框）、`glassSettingsButton`（设置按钮）、`glassHomeTabs`（首页分区标签）。
  - 「恢复液态玻璃默认设置」。
- 上述键纳入 `Preferences.defaults` 与备份校验（`glassTransparency` 0.2...1、`glassReadability` 0...1）。
- 首页的 3 个自绘 chrome 走 `View.bilipaiGlass(...)`；系统底栏/导航栏由 Xcode 27 / iOS 27 SDK 的原生 Liquid Glass 提供。

## iOS 没有对应接口的部分

SwiftUI 的 `Glass` 只提供 `regular` / `clear` / `identity`、`tint(Color?)` 和 `interactive(Bool)`；
`UIView` 的 `UIGlassEffect` 也只有 style / tintColor / interactive。Apple 不开放连续模糊半径、
饱和度、折射、渐进模糊、色散、形变这些数值参数。因此本页没有伪造这些滑杆，只提供 iOS 上能生效的
透明度、可读性与场景开关。`glassTransparency` 是 tint alpha 的近似，不是系统玻璃的真实 alpha。

未移植：Android 的 8 个场景全量开关、材质预设、渐进模糊曲线、色散、形变、动效风格、弹窗配色、
液态玻璃预设导入/分享。
