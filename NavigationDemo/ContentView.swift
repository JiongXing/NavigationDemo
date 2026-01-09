//
//  ContentView.swift
//  NavigationDemo
//
//  Created by jxing on 2026/1/9.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        NavigationStack(path: $router.path) {
            MainTabView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppRouter())
}
