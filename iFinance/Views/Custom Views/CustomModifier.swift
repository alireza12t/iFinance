//
//  CustomModifier.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI

// Custom Modifier to allow numeric and negative input
struct NumericTextFieldModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .keyboardType(.numbersAndPunctuation)
            .onReceive(NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification)) { obj in
                if let textField = obj.object as? UITextField {
                    let text = textField.text ?? ""
                    let filtered = text.filter { "-0123456789.".contains($0) }
                    if text != filtered {
                        textField.text = filtered
                    }
                }
            }
    }
}

extension View {
    func numericTextField() -> some View {
        self.modifier(NumericTextFieldModifier())
    }
}
