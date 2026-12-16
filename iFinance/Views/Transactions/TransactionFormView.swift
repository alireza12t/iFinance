//
//  AddTransactionView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

enum TransactionType: String, CaseIterable {
    case deposit = "Deposit"
    case withdraw = "Withdraw"
}

struct TransactionFormView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedTransactionType: TransactionType?
    @State private var showingDetailsForm = false

    var body: some View {
        NavigationView {
            VStack {
                if let selectedTransactionType = selectedTransactionType {
                    if showingDetailsForm {
                        TransactionDetailsFormView(transactionType: selectedTransactionType)
                    } else {
                        TransactionTypeSelectionView { type in
                            self.selectedTransactionType = type
                            self.showingDetailsForm = true
                        }
                    }
                } else {
                    TransactionTypeSelectionView { type in
                        self.selectedTransactionType = type
                        self.showingDetailsForm = true
                    }
                }
            }
            .navigationTitle("New Transaction")
            .navigationBarItems(trailing: Button("Cancel") {
                dismiss()
            })
        }
    }
}

struct TransactionTypeSelectionView: View {
    var onSelection: (TransactionType) -> Void

    var body: some View {
        VStack {
            Text("Select Transaction Type")
                .font(.headline)
                .padding()

            ForEach(TransactionType.allCases, id: \.self) { type in
                Button(action: {
                    onSelection(type)
                }) {
                    Text(type.rawValue)
                        .foregroundColor(.blue)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                }
                .padding()
            }
        }
    }
}

struct TransactionDetailsFormView: View {
    var transactionType: TransactionType
    @State private var amount: String = ""
    @State private var selectedAccount: BankAccount?
    @State private var selectedInvestment: InvestmentAccount?
    @State private var selectedCreditCard: CreditCard?
    @Environment(\.dismiss) var dismiss
    @ObservedResults(BankAccount.self) var accounts

    var body: some View {
        Form {
            Section(header: Text("Amount")) {
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)
            }

            Section(header: Text("Account")) {
                Picker("Select Account", selection: $selectedAccount) {
                    ForEach(accounts, id: \.self) { account in
                        Text(account.name).tag(account as BankAccount?)
                    }
                }
            }

            Section(header: Text("Investment Account")) {
                if let selectedAccount = selectedAccount {
                    Picker("Select Investment Account", selection: $selectedInvestment) {
                        ForEach([selectedAccount.investment].compactMap { $0 }, id: \.self) { investment in
                            Text(investment.id.uuidString).tag(investment as InvestmentAccount?)
                        }
                    }
                }
            }

            Section(header: Text("Credit Card")) {
                Picker("Select Credit Card", selection: $selectedCreditCard) {
                    ForEach(accounts.flatMap { $0.creditCards }, id: \.self) { creditCard in
                        Text(creditCard.name).tag(creditCard as CreditCard?)
                    }
                }
            }

            Button(action: saveTransaction) {
                Text("Save")
                    .foregroundColor(.blue)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
            }
            .padding()
        }
        .navigationTitle(transactionType.rawValue)
    }

    private func saveTransaction() {
        guard let amountValue = Double(amount) else { return }

        let transaction = Transaction()
        transaction.id = UUID()
        transaction.amount = amountValue
        transaction.date = Date()
        transaction.type = transactionType.rawValue
        transaction.account = selectedAccount
        transaction.creditCard = selectedCreditCard
        transaction.investment = selectedInvestment

        let realm = RealmWrapper.shared.realm
        try? realm.write {
            if transactionType == .deposit {
                if let selectedAccount = selectedAccount {
                    selectedAccount.chequing?.value += amountValue
                }
                if let selectedInvestment = selectedInvestment {
                    let newValue = InvestmentValue()
                    newValue.id = UUID()
                    newValue.value = amountValue
                    newValue.date = Date()
                    newValue.currency = "CAD"
                    selectedInvestment.values.append(newValue)
                }
            } else {
                if let selectedAccount = selectedAccount {
                    selectedAccount.chequing?.value -= amountValue
                }
                if let selectedInvestment = selectedInvestment, let latestValue = selectedInvestment.values.last {
                    latestValue.value -= amountValue
                }
                if let selectedCreditCard = selectedCreditCard {
                    selectedCreditCard.debtValue += amountValue
                }
            }
            if let selectedAccount = selectedAccount {
                selectedAccount.transactions.append(transaction)
            }
            if let selectedCreditCard = selectedCreditCard {
                let account = accounts.first { $0.creditCards.contains(selectedCreditCard) }
                account?.transactions.append(transaction)
            }
            if let selectedInvestment = selectedInvestment {
                let account = accounts.first { $0.investment == selectedInvestment }
                account?.transactions.append(transaction)
            }
        }
        dismiss()
    }
}

struct TransactionFormView_Previews: PreviewProvider {
    static var previews: some View {
        TransactionFormView()
    }
}
