//
//  AccountsView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

struct AccountsView: View {
    @ObservedResults(BankAccount.self) var accounts
    @State private var showingAddAccountView = false

    var body: some View {
        NavigationView {
            List {
                ForEach(accounts, id: \.self) { account in
                    NavigationLink(destination: AccountDetailView(account: account)) {
                        AccountRow(account: account)
                            .padding(10)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color(UIColor(data: account.color ?? Data()) ?? .black).opacity(0.2))
                            )
                    }
                    .listRowBackground(Color.clear)
                }
                .onDelete(perform: deleteAccounts)
            }
            .navigationBarTitle("Accounts")
            .navigationBarItems(trailing: Button(action: {
                showingAddAccountView.toggle()
            }) {
                Image(systemName: "plus")
            })
            .sheet(isPresented: $showingAddAccountView) {
                AddAccountView()
            }
        }
    }

    private func deleteAccounts(offsets: IndexSet) {
        offsets.map { accounts[$0] }.forEach { account in
            RealmWrapper.shared.deleteObject(account)
        }
    }
}

struct AccountRow: View {
    var account: BankAccount

    var body: some View {
        VStack(alignment: .leading) {
            Text(account.name)
                .font(.headline)
            
            if let chequing = account.chequing {
                Text("Chequing: \(chequing.value, specifier: "%.2f")")
            }
            if let investment = account.investment {
                Text("Investment: \(investment.latestBalance, specifier: "%.2f")")
            }
            ForEach(account.creditCards, id: \.self) { creditCard in
                VStack(alignment: .leading) {
                    Text("\(creditCard.name) - \(creditCard.type)")
                        .font(.title2)
                    Text("Limit: \(creditCard.limit, specifier: "%.2f")")
                    Text("Debt: \(creditCard.debtValue, specifier: "%.2f")")
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(UIColor(data: account.color ?? Data()) ?? .black).opacity(0.1))
                )
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(UIColor(data: account.color ?? Data()) ?? .black).opacity(0.2))
        )
    }
}

extension UIColor {
    var color: Color {
        Color(self)
    }
}

struct AccountsView_Previews: PreviewProvider {
    static var previews: some View {
        AccountsView()
    }
}
