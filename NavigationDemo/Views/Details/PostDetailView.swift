//
//  PostDetailView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 帖子详情页视图
struct PostDetailView: View {
    let postId: String
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // 帖子标题
                Text("帖子详情")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                
                // 帖子ID
                Text("帖子ID: \(postId)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                // 帖子内容
                Text("这是帖子 \(postId) 的详细内容。这里可以展示帖子的完整信息，包括文字、图片、评论等内容。")
                    .font(.body)
                    .lineSpacing(8)
                    .padding(.horizontal)
                
                // 模拟内容区域
                ForEach(1...5, id: \.self) { index in
                    Text("内容段落 \(index)")
                        .font(.body)
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("帖子详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PostDetailView(postId: "1")
    }
}
