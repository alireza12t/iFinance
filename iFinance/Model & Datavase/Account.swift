//
//  BankAccount.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import Foundation
import RealmSwift

class BankAccount: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var name: String
    @Persisted var color: Data?
    @Persisted var chequing: ChequingAccount?
    @Persisted var investment: InvestmentAccount?
    @Persisted var creditCards = List<CreditCard>()
    @Persisted var transactions = List<Transaction>()
}

class ChequingAccount: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var value: Double
    @Persisted var currency: String = "CAD"
}
