//
//  SettingsView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

/// 设置页视图
struct SettingsView: View {
    var body: some View {
        List {
            Section("账户设置") {
                SettingsRow(icon: "person.circle", title: "个人资料", color: .blue)
                SettingsRow(icon: "lock", title: "隐私设置", color: .green)
                SettingsRow(icon: "bell", title: "通知设置", color: .orange)
            }
            
            Section("通用设置") {
                SettingsRow(icon: "globe", title: "语言", color: .purple)
                SettingsRow(icon: "moon", title: "深色模式", color: .indigo)
                SettingsRow(icon: "square.and.arrow.up", title: "分享应用", color: .pink)
            }
            
            Section("关于") {
                SettingsRow(icon: "info.circle", title: "关于我们", color: .gray)
                SettingsRow(icon: "doc.text", title: "使用条款", color: .gray)
                SettingsRow(icon: "hand.raised", title: "隐私政策", color: .gray)
            }
        }
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// 设置行视图
struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            Text(title)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
                .font(.caption)
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
