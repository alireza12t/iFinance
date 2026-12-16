//
//  NumberFormatter.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/15/24.
//

import Foundation

private let currencyFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .currency
    formatter.currencySymbol = "$"
    return formatter
}()
