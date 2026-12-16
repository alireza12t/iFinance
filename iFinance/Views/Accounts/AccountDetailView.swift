//
//  AccountDetailView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift

struct AccountDetailView: View {
    var account: BankAccount

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(account.name)
                .font(.largeTitle)
                .padding(.bottom, 20)
            
            if let chequing = account.chequing {
                Text("Chequing: \(chequing.value, specifier: "%.2f")")
                    .font(.title2)
            }
            if let investment = account.investment {
                Text("Investment: \(investment.latestBalance, specifier: "%.2f")")
                    .font(.title2)
            }
            ForEach(account.creditCards, id: \.self) { creditCard in
                VStack(alignment: .leading) {
                    Text(creditCard.type)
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
            Spacer()
        }
        .padding()
        .navigationBarTitle("Account Details", displayMode: .inline)
    }
}

struct AccountDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let realm = try! Realm()
        let account = BankAccount()
        account.id = UUID()
        account.name = "Sample Account"
        account.color = UIColor.blue.data
        
        try! realm.write {
            realm.add(account)
        }
        
        return NavigationView {
            AccountDetailView(account: account)
        }
    }
}
