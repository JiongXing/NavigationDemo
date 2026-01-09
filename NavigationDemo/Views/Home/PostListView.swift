//
//  PostListView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 首页-帖子列表视图
struct PostListView: View {
    @EnvironmentObject var router: AppRouter
    
    /// 模拟帖子数据
    let posts = [
        "帖子1",
        "帖子2",
        "帖子3",
        "帖子4",
        "帖子5"
    ]
    
    var body: some View {
        List {
            ForEach(Array(posts.enumerated()), id: \.offset) { index, post in
                PostRow(title: post, postId: "\(index + 1)")
            }
        }
        .navigationTitle("首页")
    }
}

/// 帖子行视图
struct PostRow: View {
    let title: String
    let postId: String
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        Button(action: {
            router.navigate(to: .postDetail(postId: postId))
        }) {
            HStack {
                Text(title)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
                    .font(.caption)
            }
        }
    }
}

#Preview {
    PostListView()
        .environmentObject(AppRouter())
}
