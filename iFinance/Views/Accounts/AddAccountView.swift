import SwiftUI
import RealmSwift

struct AddAccountView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedResults(BankAccount.self) var accounts
    
    @State private var selectedBank: Bank = banks[0]
    @State private var availableBanks: [Bank] = banks
    @State private var chequingValue: String = ""
    @State private var investmentValues: [(value: String, date: Date)] = []
    @State private var creditCards: [(id: UUID, name: String, limit: String, debtValue: String, type: String)] = []
    private let cardTypes = ["AMEX", "VISA", "MasterCard", "Other"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Bank Details")) {
                    Picker("Bank", selection: $selectedBank) {
                        ForEach(availableBanks, id: \.name) { bank in
//                            HStack {
//                                Image(bank.logo)
//                                    .resizable()
//                                    .frame(width: 20, height: 20)
                                Text(bank.name).tag(bank)
//                            }
                        }
                    }
                }

                Section(header: Text("Chequing Account")) {
                    TextField("Value", text: $chequingValue)
                        .keyboardType(.decimalPad)
                }

                Section(header: Text("Investment Account")) {
                    ForEach(investmentValues.indices, id: \.self) { index in
                        VStack {
                            TextField("Value", text: $investmentValues[index].value)
                                .numericTextField()
                            DatePicker("Date", selection: $investmentValues[index].date, displayedComponents: .date)
                        }
                    }
                    Button(action: addInvestmentValue) {
                        Text("Add Investment Value")
                    }
                }

                Section(header: Text("Credit Cards")) {
                    ForEach(creditCards.indices, id: \.self) { index in
                        VStack {
                            TextField("Name", text: $creditCards[index].name)
                                .foregroundColor(.primary)  // Ensure text is visible
                                .onChange(of: creditCards[index].name) { newValue in
                                    print("Name changed: \(newValue)")
                                }
                            TextField("Limit", text: $creditCards[index].limit)
                                .keyboardType(.decimalPad)
                                .foregroundColor(.primary)  // Ensure text is visible
                            TextField("Debt Value", text: $creditCards[index].debtValue)
                                .numericTextField()
                                .foregroundColor(.primary)  // Ensure text is visible
                            Picker("Type", selection: $creditCards[index].type) {
                                ForEach(cardTypes, id: \.self) { type in
                                    Text(type).tag(type)
                                }
                            }
                        }
                    }
                    Button(action: addCreditCard) {
                        Text("Add Credit Card")
                    }
                }

                Button(action: addAccount) {
                    Text("Save")
                }
            }
            .navigationBarTitle("New Account", displayMode: .inline)
            .navigationBarItems(trailing: Button("Cancel") {
                dismiss()
            })
            .onAppear {
                updateAvailableBanks()
            }
        }
    }

    private func updateAvailableBanks() {
        let usedBanks = Set(accounts.map { $0.name })
        availableBanks = banks.filter { !usedBanks.contains($0.name) }
        selectedBank = availableBanks.first ?? banks[0]
    }

    private func addInvestmentValue() {
        investmentValues.append((value: "", date: Date()))
    }

    private func addCreditCard() {
        creditCards.append((id: UUID(), name: "", limit: "", debtValue: "", type: cardTypes[0]))
    }

    private func addAccount() {
        DispatchQueue.main.async {
            let newAccount = BankAccount()
            newAccount.id = UUID()
            newAccount.name = selectedBank.name
            newAccount.color = UIColor(selectedBank.color).data

            if let chequingValue = Double(chequingValue), chequingValue != 0 {
                let chequing = ChequingAccount()
                chequing.id = UUID()
                chequing.value = chequingValue
                chequing.currency = "CAD"
                newAccount.chequing = chequing
            }

            if !investmentValues.isEmpty {
                let investment = InvestmentAccount()
                investment.id = UUID()
                for investmentValue in investmentValues {
                    if let value = Double(investmentValue.value) {
                        let newValue = InvestmentValue()
                        newValue.id = UUID()
                        newValue.value = value
                        newValue.date = investmentValue.date
                        newValue.currency = "CAD"
                        investment.values.append(newValue)
                    }
                }
                newAccount.investment = investment
            }

            for card in creditCards {
                if let limit = Double(card.limit), let debtValue = Double(card.debtValue) {
                    let creditCard = CreditCard()
                    creditCard.id = UUID()
                    creditCard.name = card.name.isEmpty ? "\(selectedBank.abbreviation) \(card.type)" : card.name
                    creditCard.limit = limit
                    creditCard.debtValue = debtValue
                    creditCard.type = card.type
                    creditCard.currency = "CAD"
                    newAccount.creditCards.append(creditCard)
                }
            }

            RealmWrapper.shared.addObject(newAccount)
            dismiss()
        }
    }
}

extension UIColor {
    var data: Data? {
        try? NSKeyedArchiver.archivedData(withRootObject: self, requiringSecureCoding: false)
    }

    convenience init?(data: Data) {
        guard let color = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(data) as? UIColor else {
            return nil
        }
        self.init(cgColor: color.cgColor)
    }
}

struct AddAccountView_Previews: PreviewProvider {
    static var previews: some View {
        AddAccountView()
    }
}
