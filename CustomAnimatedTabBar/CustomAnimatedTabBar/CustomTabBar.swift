//
//  CustomTabBar.swift
//  CustomAnimatedTabBar
//
//  Created by Zohaib on 12/11/2025.
//

import SwiftUI

enum Tab: String, CaseIterable {
    case home = "house.fill"
    case explore = "magnifyingglass"
    case notification = "bell.fill"
    case profile = "person.fill"
}

struct CustomTabBar: View {
    @Binding var selectedTab: Tab
    var animatedNamespace: Namespace.ID
    
    private var tabItems: [Tab] { Tab.allCases }
    
    var body: some View {
        HStack {
            ForEach(tabItems, id: \.self) { tab in
                Spacer()
                tabButton(for: tab)
                Spacer()
            }
        }
        .padding(.horizontal)
        .frame(height: 70)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.black)
                .shadow(radius: 5)
        )
        .padding(.horizontal)
        .padding(.bottom, 10)
    }
}

// MARK: - Components
private extension CustomTabBar {
    func tabButton(for tab: Tab) -> some View {
        Button(action: {
            withAnimation(.spring()) {
                self.selectedTab = tab
            }
        }) {
            VStack {
                tabIcon(for: tab)
                if selectedTab == tab {
                    Circle()
                        .matchedGeometryEffect(id: "indicator", in: animatedNamespace)
                        .frame(width: 6, height: 6)
                        .foregroundStyle(.white)
                        .offset(y: 4)
                }
            }
            .padding()
        }
    }
    
    func tabIcon(for tab: Tab) -> some View {
        ZStack {
            if selectedTab == tab {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 40, height: 40)
                    .scaleEffect(1.2)
                    .rotationEffect(.degrees(360))
                    .animation(.easeOut(duration: 0.4), value: selectedTab)
            }
            
            Image(systemName: tab.rawValue)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(selectedTab == tab ? .white : .gray)
                .scaleEffect(selectedTab == tab ? 1.2 : 1.0)
                .rotation3DEffect(
                    .degrees(selectedTab == tab ? 340 : 0),
                    axis: (x: 0.0, y: 1.0, z: 0.0)
                )
                .animation(.interpolatingSpring(stiffness: 100, damping: 50), value: selectedTab)
        }
    }
}
