//
//  SettingsView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

struct SettingsView: View {
    @ObservedResults(BankAccount.self) var accounts

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("General Settings")) {
                    HStack {
                        Text("Default Currency:")
                        Spacer()
                        Text("CAD")
                    }
                }
                
                Section(header: Text("Delete Data")) {
                    Button(action: clearAllData) {
                        Text("Delete All Data")
                            .foregroundColor(.red)
                    }
                    
                    Button(action: clearAllTransactions) {
                        Text("Delete All Transactions")
                            .foregroundColor(.red)
                    }
                    
                    Button(action: clearAllAccounts) {
                        Text("Delete All Accounts")
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationBarTitle("Settings", displayMode: .inline)
        }
    }

    private func clearAllData() {
        let realm = RealmWrapper.shared.realm
        do {
            try realm.write {
                realm.deleteAll()
            }
        } catch {
            print("Failed to clear data: \(error.localizedDescription)")
        }
    }

    private func clearAllTransactions() {
        let realm = RealmWrapper.shared.realm
        do {
            try realm.write {
                for account in accounts {
                    realm.delete(account.transactions)
                }
            }
        } catch {
            print("Failed to clear transactions: \(error.localizedDescription)")
        }
    }

    private func clearAllAccounts() {
        let realm = RealmWrapper.shared.realm
        do {
            try realm.write {
                realm.delete(accounts)
            }
        } catch {
            print("Failed to clear accounts: \(error.localizedDescription)")
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
