//
//  CreditCard.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/15/24.
//

import Foundation
import RealmSwift

class CreditCard: Object, ObjectKeyIdentifiable {
    @Persisted(primaryKey: true) var id: UUID
    @Persisted var name: String
    @Persisted var limit: Double
    @Persisted var debtValue: Double
    @Persisted var type: String
    @Persisted var currency: String = "CAD"
}
