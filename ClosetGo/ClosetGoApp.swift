//
//  ClosetGoApp.swift
//  ClosetGo
//
//  Created by Mars Lee on 2025/12/4.
//

import SwiftUI

@main
struct ClosetGoApp: App {
    init() {
        // Configure TabBar appearance to fix initial transparency issue
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            TabbarView()
                .accentColor(ColorTheme.primary)
                .tint(ColorTheme.primary)
        }
    }
}
