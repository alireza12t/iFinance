//
//  CustomTabBarView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/15/24.
//

import SwiftUI

struct CustomTabBarView: View {
    @Binding var selectedTab: Int
    @Binding var showingTransactionForm: Bool

    var body: some View {
        HStack {
            TabBarButton(imageName: "list.bullet", title: "Transactions", selectedTab: $selectedTab, tabIndex: 0)
            
            Spacer()
            
            TabBarButton(imageName: "folder", title: "Accounts", selectedTab: $selectedTab, tabIndex: 1)
            
            Spacer()
            
            PlusButton(showingTransactionForm: $showingTransactionForm)
            
            Spacer()
            
            TabBarButton(imageName: "sum", title: "Summary", selectedTab: $selectedTab, tabIndex: 2)
            
            Spacer()
            
            TabBarButton(imageName: "gear", title: "Settings", selectedTab: $selectedTab, tabIndex: 3)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(Capsule())
        .shadow(radius: 5)
        .padding(.horizontal)
    }
}

struct TabBarButton: View {
    let imageName: String
    let title: String
    @Binding var selectedTab: Int
    let tabIndex: Int

    var body: some View {
        Button(action: {
            selectedTab = tabIndex
        }) {
            VStack {
                Image(systemName: imageName)
                    .font(.system(size: 20))
                    .foregroundColor(selectedTab == tabIndex ? .blue : .gray)
                Text(title)
                    .font(.caption)
                    .foregroundColor(selectedTab == tabIndex ? .blue : .gray)
            }
        }
    }
}

struct PlusButton: View {
    @Binding var showingTransactionForm: Bool

    var body: some View {
        Button(action: {
            showingTransactionForm = true
        }) {
            Image(systemName: "plus.circle.fill")
                .resizable()
                .frame(width: 60, height: 60)
                .foregroundColor(.blue)
                .background(Color.white)
                .clipShape(Circle())
                .shadow(radius: 5)
        }
    }
}
