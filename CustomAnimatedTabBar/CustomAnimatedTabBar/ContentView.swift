//
//  ContentView.swift
//  CustomAnimatedTabBar
//
//  Created by Zohaib on 12/11/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab  = .home
    @Namespace private var animationNamespace
    
    var body: some View {
        ZStack(alignment: .bottom){
            TabView(selection: $selectedTab){
                Color.blue.opacity(0.4)
                    .ignoresSafeArea()
                    .tag(Tab.home)
                Color.green.opacity(0.4)
                    .ignoresSafeArea()
                    .tag(Tab.explore)
                Color.orange.opacity(0.4)
                    .ignoresSafeArea()
                    .tag(Tab.notification)
                Color.pink.opacity(0.4)
                    .ignoresSafeArea()
                    .tag(Tab.profile)
            }
            CustomTabBar(selectedTab: $selectedTab, animatedNamespace: animationNamespace)
        }
    }
}

#Preview {
    ContentView()
}
