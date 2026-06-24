# 🛂 PassportApp

基于 Swift 和 UIKit 开发的 iOS 护照应用，用于 **NIT3213 移动应用开发**（维多利亚大学）课程作业。

---

## ✨ 功能介绍

| # | 功能 | 说明 |
|---|------|------|
| 1 | **护照主页** | 展示头像、姓名、生日、国籍信息 |
| 2 | **应用图标 & 启动页** | 自定义图标（浅色 / 深色 / 着色）和品牌启动页 |
| 3 | **自适应布局** | 完整支持 iPhone / iPad 横竖屏的 Auto Layout |
| 4 | **国家地图视图** | 点击国家后跳转至 MapKit 地图，显示唯一定位图钉 |
| 5 | **国家详情** | 详情页展示国家概览及热门旅游景点 |
| 6 | **当地实时时间** | 显示各国当前本地时间，每 60 秒自动刷新 |

---

## 🗂 项目结构

```
PassportApp/
├── AppDelegate.swift                  # 应用入口
├── SceneDelegate.swift                # 窗口与导航初始化
├── ViewController.swift               # 主页面 — 护照卡片 + 国家列表
├── CountryDetailViewController.swift  # 详情页 — 地图、国家信息、实时时间
├── PassportData.swift                 # 数据模型与示例数据
├── Assets.xcassets/
│   ├── AppIcon.appiconset/            # 应用图标（浅色、深色、着色三套）
│   ├── LaunchPassport.imageset/       # 启动页图片
│   └── ProfilePhoto.imageset/         # 护照头像
└── Base.lproj/
    ├── Main.storyboard                # 根 Storyboard
    └── LaunchScreen.storyboard        # 启动页布局

PassportAppTests/
└── PassportAppTests.swift             # 数据模型单元测试
```

---

## 🚀 快速开始

### 环境要求

- macOS 安装 **Xcode 16.3 或更新版本**
- iOS 模拟器运行 **iOS 18.4+**
- 无任何第三方依赖，仅使用系统框架 UIKit、MapKit、CoreLocation

### 运行应用

1. 克隆或下载本仓库
2. 用 Xcode 打开 `PassportApp.xcodeproj`
3. 选择 iPhone 或 iPad 模拟器
4. 按 **⌘ R** 构建并运行

### 运行单元测试

在 Xcode 中按 **⌘ U** 即可运行 `PassportAppTests` 中的全部测试用例。

---

## 🧪 单元测试

`PassportAppTests.swift` 包含 8 个测试用例：

- 护照信息字段不为空
- 国家列表不为空
- 每个国家的必填字段完整（名称、代码、首都、到访日期）
- 时区标识符为合法 IANA 字符串
- `currentLocalTime()` 返回非空字符串
- 地图距离为正数
- 坐标在合法经纬度范围内
- 每个国家至少有一个景点

---

---

## 🌏 已收录国家

| 国旗 | 国家 | 首都 | 到访时间 |
|------|------|------|----------|
| 🇯🇵 | 日本 | 东京 | 2024 年 4 月 |
| 🇫🇷 | 法国 | 巴黎 | 2023 年 7 月 |
| 🇸🇬 | 新加坡 | 新加坡 | 2025 年 1 月 |
| 🇨🇦 | 加拿大 | 渥太华 | 2022 年 9 月 |
| 🇳🇿 | 新西兰 | 惠灵顿 | 2024 年 11 月 |

---

## 🛠 技术说明

- **纯代码 Auto Layout** — 所有约束通过 `NSLayoutConstraint` 以代码方式编写，主视图不依赖 Storyboard 约束
- **MapKit 单图钉** — 使用 `MKPointAnnotation`，每次进入详情页先调用 `removeAnnotations` 确保只显示一个图钉
- **Timer 内存管理** — `CountryDetailViewController` 在 `deinit` 中调用 `timer?.invalidate()`，防止循环引用
- **tableHeightConstraint 修复** — 在读取 `contentSize.height` 前调用 `tableView.layoutIfNeeded()`，解决首次 layout 时高度为 0 的问题
- **Swift 版本** — Swift 5.0，部署目标 iOS 18.4，同时支持 iPhone 和 iPad（`TARGETED_DEVICE_FAMILY = "1,2"`）

---

## 📄 许可

本项目为维多利亚大学 NIT3213 课程学术作业，仅供学习参考。
