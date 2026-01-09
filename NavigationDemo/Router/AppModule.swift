//
//  AppModule.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 应用模块工厂类，负责根据导航目标构建对应的视图
struct AppModule {
    /// 根据导航目标构建对应的视图
    /// - Parameter destination: 导航目标
    /// - Returns: 对应的视图
    @ViewBuilder
    static func build(destination: Destination) -> some View {
        switch destination {
        // 帖子相关
        case .postDetail(let postId):
            PostDetailView(postId: postId)
        
        // 用户相关
        case .profileDetail(let userId):
            ProfileDetailView(userId: userId)
        case .settings:
            SettingsView()
        }
    }
}
