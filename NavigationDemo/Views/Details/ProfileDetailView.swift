//
//  ProfileDetailView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 我的资料详情页视图
struct ProfileDetailView: View {
    let userId: String
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // 头像区域
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.blue)
                    .padding(.top, 20)
                
                // 用户信息
                VStack(spacing: 12) {
                    Text("用户名")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("user@example.com")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("用户ID: \(userId)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.top, 4)
                }
                
                Divider()
                    .padding(.horizontal)
                
                // 详细信息列表
                VStack(alignment: .leading, spacing: 16) {
                    InfoRow(title: "昵称", value: "用户名")
                    InfoRow(title: "邮箱", value: "user@example.com")
                    InfoRow(title: "注册时间", value: "2024-01-01")
                    InfoRow(title: "个人简介", value: "这是用户的个人简介信息")
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("资料详情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// 信息行视图
struct InfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.body)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        ProfileDetailView(userId: "user_001")
    }
}
