//
//  ContentView.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//

import SwiftUI

struct MainView: View {
    @State private var showAlertSearch = false
    @State private var showAlertCart = false
    
    var body: some View {
        TabView {
            NavigationStack {
                ListingsView()
                    .navigationTitle("title_home")
                    .toolbar {
                        // buttons upper right
                        ToolbarItemGroup(placement: .navigationBarTrailing) {
                            Button(action: {
                                showAlertSearch = true
                            }) {
                                Image("search")
                            }
                            .alert("Search", isPresented: $showAlertSearch) {
                                        Button("OK", role: .cancel) { }
                            }
                            .foregroundColor(AppStyle.Colors.tasman)
                            
                            Button(action: {
                                showAlertCart = true
                            }) {
                                Image("cart")
                            }
                            .alert("Cart", isPresented: $showAlertCart) {
                                        Button("OK", role: .cancel) { }
                            }
                            .foregroundColor(AppStyle.Colors.tasman)
                        }
                    }
                    
            }
            .tabItem {
                Label("title_home", image: "search")
                    .foregroundColor(AppStyle.Colors.tasman)
            }
            
            
            NavigationStack {
                WatchlistView()
                    .navigationTitle("title_fav")
            }
            .tabItem {
                Label("title_fav", image: "watchlist")
                    .foregroundColor(AppStyle.Colors.tasman)
            }
            
            NavigationStack {
                MyTradeMeView()
                    .navigationTitle("title_my")
            }
            .tabItem {
                Label("title_my", image: "profile-16")
                    .foregroundColor(AppStyle.Colors.tasman)
            }
        }
    }
}

#Preview {
    MainView()
}
