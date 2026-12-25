//
//  ContentView.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 24/12/26.
//

import SwiftUI

struct ContentView: View {
    @State var selectedTab = "Home"
    
    init() {
        let appearance = UITabBarAppearance()
        appearance.stackedLayoutAppearance.selected.iconColor = .green
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.label]
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        VStack {
            TabView(selection: $selectedTab) {
                HomeView().tag("Home")
                    .tabItem {
                        Image(systemName: "house")
                        Text("Home")
                    }
                
                HistoryView().tag("Chart")
                    .tabItem {
                        Image(systemName: "chart.line.downtrend.xyaxis")
                        Text("History")
                        
                    }
            }
            
        }.padding()
    }
}

#Preview {
    ContentView()
}
