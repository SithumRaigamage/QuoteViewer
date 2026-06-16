//
//  ContentView.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var vm = QuoteViewModel()
    
    var body: some View {
        
        TabView {
            
            NavigationStack {
                QuoteListView()
            }
            .tabItem {
                Label("Quotes", systemImage: "book")
            }
            
            NavigationStack {
                likeView()
            }
            .tabItem {
                Label("Search", systemImage: "magnifyingglass")
            }
        }
        
    }
}

#Preview {
    ContentView()
}
