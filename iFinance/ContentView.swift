//
//  ContentView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            TransactionsView()
                .tabItem {
                    Label("Transactions", systemImage: "list.bullet")
                }
                .tag(0)

            AccountsView()
                .tabItem {
                    Label("Accounts", systemImage: "folder")
                }
                .tag(1)

            SummaryView()
                .tabItem {
                    Label("Summary", systemImage: "sum")
                }
                .tag(2)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(3)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
