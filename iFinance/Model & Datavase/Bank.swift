//
//  Banks.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI

struct Bank: Hashable, Identifiable {
    let id = UUID()
    let name: String
    let color: Color
    let abbreviation: String
}

let banks = [
    Bank(name: "Bank of Montreal (BMO)", color: Color.blue, abbreviation: "BMO"),
    Bank(name: "Bank of Nova Scotia (Scotiabank)", color: Color.red, abbreviation: "Scotiabank"),
    Bank(name: "Canadian Imperial Bank of Commerce (CIBC)", color: Color.red, abbreviation: "CIBC"),
    Bank(name: "Royal Bank of Canada (RBC)", color: Color.blue, abbreviation: "RBC"),
    Bank(name: "Toronto-Dominion Bank (TD)", color: Color.green, abbreviation: "TD"),
    Bank(name: "National Bank of Canada", color: Color.red, abbreviation: "NBC"),
    Bank(name: "Desjardins Group", color: Color.green, abbreviation: "Desjardins"),
    Bank(name: "HSBC Bank Canada", color: Color.red, abbreviation: "HSBC"),
    Bank(name: "Laurentian Bank of Canada", color: Color.blue, abbreviation: "Laurentian"),
    Bank(name: "American Express Canada (Amex)", color: Color.blue, abbreviation: "Amex"),
    Bank(name: "Sun Life", color: Color.yellow, abbreviation: "SunLife")
]
