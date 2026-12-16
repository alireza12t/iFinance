//
//  TransactionsView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

struct TransactionsView: View {
    @ObservedResults(BankAccount.self) var accounts
    @State private var showingTransactionForm = false

    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(accounts.flatMap { $0.transactions }, id: \.self) { transaction in
                        TransactionRow(transaction: transaction)
                    }
                }
                .navigationTitle("Transactions")
                .navigationBarItems(trailing: Button(action: {
                    showingTransactionForm = true
                }) {
                    Image(systemName: "plus")
                })
            }
        }
        .sheet(isPresented: $showingTransactionForm) {
            TransactionFormView()
        }
    }
}

struct TransactionRow: View {
    var transaction: Transaction

    var body: some View {
        HStack {
            Image(systemName: transaction.type == "Deposit" ? "arrow.down.circle.fill" : "arrow.up.circle.fill")
                .foregroundColor(transaction.type == "Deposit" ? .green : .red)
                .font(.title2)
            VStack(alignment: .leading) {
                if let account = transaction.account {
                    Text("Account: \(account.name)")
                }
                if let creditCard = transaction.creditCard {
                    Text("Credit Card: \(creditCard.name)")
                }
                if let investment = transaction.investment {
                    Text("Investment: \(investment.id.uuidString)")
                }
                Text("Amount: \(currencyFormatter.string(from: NSNumber(value: transaction.amount)) ?? "")")
            }
            Spacer()
            Text(transaction.type)
                .foregroundColor(.gray)
        }
        .padding()
    }
    
    private let currencyFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        return formatter
    }()

}

struct TransactionsView_Previews: PreviewProvider {
    static var previews: some View {
        TransactionsView()
    }
}
