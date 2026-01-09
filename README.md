# NavigationDemo

一个基于 SwiftUI 的导航路由方案演示项目，展示了如何使用全局 NavigationStack + Router 对象 + 统一枚举路由的方式实现类型安全的页面导航。

## 📋 项目概述

本项目实现了一个简洁、类型安全的导航路由系统，采用以下核心设计：

- **全局 NavigationStack**：在应用入口使用 NavigationStack 包裹整个应用
- **统一路由枚举**：使用 Destination 枚举统一管理所有页面导航目标
- **Router 对象**：通过 ObservableObject 管理全局导航状态
- **工厂模式**：使用 AppModule 工厂类根据路由构建对应视图

## 🏗️ 技术架构设计

### 架构图

```
┌─────────────────────────────────────────┐
│         NavigationDemoApp               │
│  ┌───────────────────────────────────┐ │
│  │      ContentView                  │ │
│  │  ┌─────────────────────────────┐  │ │
│  │  │   NavigationStack           │  │ │
│  │  │   (绑定 router.path)         │  │ │
│  │  │  ┌───────────────────────┐  │  │ │
│  │  │  │   MainTabView         │  │  │ │
│  │  │  │   (TabBar容器)        │  │  │ │
│  │  │  │                        │  │  │ │
│  │  │  │   .navigationDestination│ │ │
│  │  │  │   (路由分发)           │  │  │ │
│  │  │  └───────────────────────┘  │  │ │
│  │  └─────────────────────────────┘  │ │
│  └───────────────────────────────────┘ │
└─────────────────────────────────────────┘
         │
         │ 注入环境对象
         ▼
┌─────────────────────────────────────────┐
│         AppRouter                       │
│  - path: NavigationPath                │
│  - navigate(to:)                       │
│  - navigateBack()                       │
│  - navigateToRoot()                     │
└─────────────────────────────────────────┘
         │
         │ 使用 Destination 枚举
         ▼
┌─────────────────────────────────────────┐
│         Destination                     │
│  - postDetail(postId:)                  │
│  - profileDetail(userId:)               │
│  - settings                             │
└─────────────────────────────────────────┘
         │
         │ 通过 AppModule.build() 构建视图
         ▼
┌─────────────────────────────────────────┐
│         AppModule                       │
│  - build(destination:) -> View          │
└─────────────────────────────────────────┘
```

### 核心组件

#### 1. AppRouter（路由管理器）

全局路由管理器，负责管理应用的导航状态。

**位置**：`Router/AppRouter.swift`

**核心功能**：
- 管理 `NavigationPath` 导航路径栈
- 提供 `navigate(to:)` 方法进行页面跳转
- 提供 `navigateBack()` 和 `navigateToRoot()` 方法进行导航控制

**使用方式**：
```swift
@EnvironmentObject var router: AppRouter

// 导航到目标页面
router.navigate(to: .postDetail(postId: "123"))
router.navigate(to: .settings)

// 返回上一页
router.navigateBack()

// 返回到根页面
router.navigateToRoot()
```

#### 2. Destination（导航目标枚举）

统一管理所有页面导航目标的枚举类型。

**位置**：`Router/Destination.swift`

**设计特点**：
- 实现 `Hashable` 协议，支持 NavigationPath
- 使用关联值传递页面参数
- 通过注释分组管理不同业务模块的路由

**示例**：
```swift
enum Destination: Hashable {
    // 帖子相关
    case postDetail(postId: String)
    
    // 用户相关
    case profileDetail(userId: String)
    case settings
}
```

#### 3. AppModule（视图工厂）

根据导航目标构建对应视图的工厂类。

**位置**：`Router/AppModule.swift`

**设计模式**：工厂模式

**核心方法**：
```swift
@ViewBuilder
static func build(destination: Destination) -> some View {
    switch destination {
    case .postDetail(let postId):
        PostDetailView(postId: postId)
    case .profileDetail(let userId):
        ProfileDetailView(userId: userId)
    case .settings:
        SettingsView()
    }
}
```

#### 4. ContentView（主视图容器）

应用的主视图容器，使用 NavigationStack 包裹整个应用。

**位置**：`ContentView.swift`

**关键实现**：
```swift
NavigationStack(path: $router.path) {
    MainTabView()
}
```

#### 5. MainTabView（TabBar 容器）

底部 TabBar 容器，配置路由分发。

**位置**：`Views/MainTabView.swift`

**关键实现**：
```swift
TabView {
    // Tab 页面...
}
.navigationDestination(for: Destination.self) { destination in
    AppModule.build(destination: destination)
}
```

## 📁 文件结构

```
NavigationDemo/
├── NavigationDemoApp.swift          # 应用入口，创建 Router 并注入环境
├── ContentView.swift                # 主视图，NavigationStack 容器
│
├── Router/                          # 路由相关文件（核心）
│   ├── AppRouter.swift              # 全局路由管理器
│   ├── Destination.swift            # 统一导航目标枚举
│   └── AppModule.swift              # 视图工厂类
│
└── Views/                           # 视图文件
    ├── MainTabView.swift            # TabBar 容器
    ├── Home/
    │   └── PostListView.swift      # 首页-帖子列表
    ├── Favorites/
    │   └── FavoritesView.swift     # 收藏页
    ├── Profile/
    │   ├── ProfileView.swift        # 我的页面
    │   └── SettingsView.swift       # 设置页
    └── Details/
        ├── PostDetailView.swift     # 帖子详情页
        └── ProfileDetailView.swift  # 资料详情页
```

## 🚀 使用示例

### 1. 在应用入口创建 Router

```swift
@main
struct NavigationDemoApp: App {
    @StateObject private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(router)
        }
    }
}
```

### 2. 在视图中进行导航

```swift
struct PostListView: View {
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        List {
            Button("查看详情") {
                router.navigate(to: .postDetail(postId: "123"))
            }
        }
    }
}
```

### 3. 添加新的导航目标

**步骤 1**：在 `Destination.swift` 中添加新的 case

```swift
enum Destination: Hashable {
    // ... 现有路由
    case newPage(param: String)  // 新增路由
}
```

**步骤 2**：在 `AppModule.swift` 中添加对应的视图构建逻辑

```swift
static func build(destination: Destination) -> some View {
    switch destination {
    // ... 现有 case
    case .newPage(let param):
        NewPageView(param: param)  // 新增视图构建
    }
}
```

**步骤 3**：在需要的地方使用新路由

```swift
router.navigate(to: .newPage(param: "value"))
```

## ✨ 设计优势

### 1. 类型安全
- 使用枚举定义路由，编译时检查，避免字符串路由的错误
- 关联值类型明确，参数传递安全

### 2. 统一管理
- 所有路由定义集中在 `Destination.swift`
- 所有视图构建逻辑集中在 `AppModule.swift`
- 路由相关文件统一放在 `Router/` 目录

### 3. 易于扩展
- 添加新路由只需两步：定义枚举 case + 添加视图构建逻辑
- 无需修改现有代码，符合开闭原则

### 4. 职责分离
- `AppRouter`：负责导航状态管理
- `Destination`：负责路由定义
- `AppModule`：负责视图构建
- 各组件职责清晰，易于维护

### 5. 符合 SwiftUI 最佳实践
- 使用 `@MainActor` 确保 UI 更新在主线程
- 使用 `@EnvironmentObject` 在视图树中共享状态
- 使用 `NavigationStack` + `NavigationPath` 实现类型安全导航

## 🔧 技术要点

### NavigationStack 与 NavigationPath

- `NavigationStack` 是 iOS 16+ 引入的新导航容器
- `NavigationPath` 是类型擦除的路径栈，可以存储不同类型的 Hashable 值
- 通过 `navigationDestination(for:)` 根据类型分发到对应的视图

### 环境对象注入

- 在应用入口创建 `@StateObject` 实例
- 通过 `.environmentObject()` 注入到视图树
- 在子视图中通过 `@EnvironmentObject` 访问

### 工厂模式应用

- `AppModule` 作为视图工厂，封装视图创建逻辑
- 主视图不需要知道具体的业务视图实现
- 便于测试和替换视图实现

## 📝 注意事项

1. **线程安全**：`AppRouter` 使用 `@MainActor` 确保所有操作在主线程执行
2. **路由参数**：Destination 枚举的关联值必须实现 Hashable
3. **视图构建**：AppModule.build() 使用 `@ViewBuilder` 支持条件视图构建
4. **TabView 导航**：TabView 切换时 NavigationPath 状态会保持

## 🎯 适用场景

本方案适用于：
- 中小型 SwiftUI 应用
- 需要统一管理导航的应用
- 需要类型安全路由的应用
- 需要易于扩展和维护的应用

## 📄 许可证

本项目仅用于演示目的。

## 👤 作者

Created by jxing on 2026/1/9.
