//
//  FavoritesView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 收藏页视图
struct FavoritesView: View {
    var body: some View {
        VStack {
            Image(systemName: "heart.fill")
                .font(.system(size: 60))
                .foregroundColor(.red)
                .padding()
            
            Text("收藏")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("暂无收藏内容")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.top, 8)
        }
        .navigationTitle("收藏")
    }
}

#Preview {
    FavoritesView()
}
