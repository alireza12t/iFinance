//
//  iFinanceApp.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

@main
struct iFinanceApp: SwiftUI.App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.realmConfiguration, Realm.Configuration.defaultConfiguration)
        }
    }
}

