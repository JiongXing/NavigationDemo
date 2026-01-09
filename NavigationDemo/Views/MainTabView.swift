//
//  MainTabView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 主 TabBar 容器视图
struct MainTabView: View {
    var body: some View {
        TabView {
            PostListView()
                .tabItem {
                    Label("首页", systemImage: "house")
                }
            
            FavoritesView()
                .tabItem {
                    Label("收藏", systemImage: "heart")
                }
            
            ProfileView()
                .tabItem {
                    Label("我的", systemImage: "person")
                }
        }
        // 统一导航目标处理
        .navigationDestination(for: Destination.self) { destination in
            AppModule.build(destination: destination)
        }
    }
}

#Preview {
    MainTabView()
}
