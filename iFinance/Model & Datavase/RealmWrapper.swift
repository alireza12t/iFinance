//
//  RealmWrapper.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import Foundation
import RealmSwift

class RealmWrapper {
    static let shared = RealmWrapper()

    private init() {
        var config = Realm.Configuration(
            schemaVersion: 1, // Increment this version number whenever you make a schema change
            migrationBlock: { migration, oldSchemaVersion in
                if oldSchemaVersion < 1 {
                    // Handle migration logic here
                    // For example, if you add a new property, set default values, etc.
                }
            }
        )
        Realm.Configuration.defaultConfiguration = config
    }

    func addObject(_ object: Object) {
        try? realm.write {
            realm.add(object)
        }
    }

    var realm: Realm {
        do {
            return try Realm()
        } catch let error {
            fatalError("Failed to initialize Realm: \(error.localizedDescription)")
        }
    }

    func write(_ block: @escaping (Realm) -> Void) {
        let realm = self.realm
        do {
            try realm.write {
                block(realm)
            }
        } catch let error {
            fatalError("Failed to write to Realm: \(error.localizedDescription)")
        }
    }

    func addObject<T: Object>(_ object: T) {
        write { realm in
            realm.add(object)
        }
    }

    func deleteObject<T: Object>(_ object: T) {
        write { realm in
            realm.delete(object)
        }
    }
    
    private func deleteAccounts(account: BankAccount) {
        try! realm.write {
            realm.delete(realm.objects(BankAccount.self).filter("id=%@",account.id))
        }
    }

    func deleteObjects<T: Object>(_ objects: Results<T>) {
        write { realm in
            realm.delete(objects)
        }
    }
}
