//
//  AppRouter.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI
import Combine

/// 全局路由管理器，负责管理应用的导航状态
@MainActor
class AppRouter: ObservableObject {
    /// 导航路径栈
    @Published var path = NavigationPath()
    
    /// 导航到指定目标页面
    /// - Parameter destination: 导航目标
    func navigate(to destination: Destination) {
        path.append(destination)
    }
    
    /// 返回上一页
    func navigateBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    /// 返回到根页面
    func navigateToRoot() {
        path.removeLast(path.count)
    }
}
