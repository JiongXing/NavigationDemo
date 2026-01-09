//
//  ProfileView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 我的页面视图
struct ProfileView: View {
    @EnvironmentObject var router: AppRouter
    
    /// 模拟用户ID
    let userId = "user_001"
    
    var body: some View {
        VStack(spacing: 20) {
            // 头像区域
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.blue)
                .padding(.top, 40)
            
            Text("用户名")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("user@example.com")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Spacer()
            
            // 资料详情按钮
            Button(action: {
                router.navigate(to: .profileDetail(userId: userId))
            }) {
                HStack {
                    Text("查看资料详情")
                        .fontWeight(.medium)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal, 20)
            
            // 设置按钮
            Button(action: {
                router.navigate(to: .settings)
            }) {
                HStack {
                    Text("设置")
                        .fontWeight(.medium)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .navigationTitle("我的")
    }
}

#Preview {
    ProfileView()
        .environmentObject(AppRouter())
}
