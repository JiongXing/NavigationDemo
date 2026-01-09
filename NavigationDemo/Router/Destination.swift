//
//  Destination.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import Foundation

/// 应用导航目标枚举，统一管理所有页面导航
enum Destination: Hashable {
    // 帖子相关
    case postDetail(postId: String)
    
    // 用户相关
    case profileDetail(userId: String)
    case settings
}
