//
//  NavigationDemoApp.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

@main
struct NavigationDemoApp: App {
    /// 全局路由管理器
    @StateObject private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(router)
        }
    }
}
