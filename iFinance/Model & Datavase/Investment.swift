//
//  InvestmentAccount.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import Foundation
import RealmSwift

class InvestmentAccount: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var values = List<InvestmentValue>()

    var latestBalance: Double {
        values.sorted(by: { $0.date < $1.date }).last?.value ?? 0.0
    }
}

class InvestmentValue: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var value: Double
    @Persisted var date: Date
    @Persisted var currency: String = "CAD"
}
