//
//  Transaction.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/15/24.
//

import Foundation
import RealmSwift

class Transaction: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var amount: Double
    @Persisted var date: Date
    @Persisted var type: String
    @Persisted var account: BankAccount?
    @Persisted var creditCard: CreditCard?
    @Persisted var investment: InvestmentAccount?
}
