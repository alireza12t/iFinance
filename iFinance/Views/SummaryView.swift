//
//  SummaryView.swift
//  iFinance
//
//  Created by Alireza Toghiani on 6/14/24.
//

import SwiftUI
import RealmSwift
import Charts

struct SummaryView: View {
    @ObservedResults(BankAccount.self) var accounts

    var totalChequing: Double {
        accounts.compactMap { $0.chequing?.value }.reduce(0, +)
    }

    var totalInvestment: Double {
        accounts.compactMap { $0.investment?.latestBalance }.reduce(0, +)
    }

    var totalDebt: Double {
        accounts.flatMap { $0.creditCards }.compactMap { $0.debtValue }.reduce(0, +)
    }

    var totalSum: Double {
        totalChequing + totalInvestment + totalDebt
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Total Summary")
                    .font(.largeTitle)
                    .padding()

                HStack {
                    Text("Total Sum:")
                    Spacer()
                    Text(currencyFormatter.string(from: NSNumber(value: totalSum)) ?? "")
                }
                .padding()

                HStack {
                    Text("Total Chequing:")
                    Spacer()
                    Text(currencyFormatter.string(from: NSNumber(value: totalChequing)) ?? "")
                }
                .padding()

                HStack {
                    Text("Total Investment:")
                    Spacer()
                    Text(currencyFormatter.string(from: NSNumber(value: totalInvestment)) ?? "")
                }
                .padding()

                HStack {
                    Text("Total Debt:")
                    Spacer()
                    Text(currencyFormatter.string(from: NSNumber(value: totalDebt)) ?? "")
                }
                .padding()

                Text("Credit Card Details")
                    .font(.headline)
                    .padding()

                ForEach(accounts.flatMap { $0.creditCards }, id: \.self) { creditCard in
                    let utilization = (creditCard.debtValue / creditCard.limit) * 100
                    HStack {
                        VStack(alignment: .leading) {
                            Text("\(creditCard.name) (\(creditCard.type))")
                                .font(.subheadline)
                            Text("Debt: \(currencyFormatter.string(from: NSNumber(value: creditCard.debtValue)) ?? "")")
                            Text("Limit: \(currencyFormatter.string(from: NSNumber(value: creditCard.limit)) ?? "")")
                            Text("Utilization: \(abs(utilization), specifier: "%.2f")%")
                                .foregroundColor(utilization > 50 ? .red : (utilization > 25 ? .orange : .green))
                        }
                        Spacer()
                        if utilization > 50 {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                                .padding(.leading)
                        } else if utilization > 25 {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)
                                .padding(.leading)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.1))
                    )
                    .padding(.bottom, 10)
                }

                Text("Investment Account Details")
                    .font(.headline)
                    .padding()

                ForEach(accounts, id: \.self) { account in
                    if let investment = account.investment {
                        VStack(alignment: .leading) {
                            Text("\(account.name.prefix(3)) Investment")
                                .font(.subheadline)
                            HStack {
                                Text("Latest Balance: \(currencyFormatter.string(from: NSNumber(value: investment.latestBalance)) ?? "")")
                                Spacer()
                            }
                            ForEach(investment.values.sorted(by: { $0.date < $1.date }), id: \.self) { investmentValue in
                                HStack {
                                    Text("Date: \(investmentValue.date, formatter: dateFormatter)")
                                    Spacer()
                                    Text("Value: \(currencyFormatter.string(from: NSNumber(value: investmentValue.value)) ?? "")")
                                }
                            }
                            InvestmentChart(investment: investment)
                                .frame(height: 200)
                                .padding()
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.gray.opacity(0.1))
                        )
                        .padding(.bottom, 10)
                    }
                }

                Spacer()
            }
            .padding()
            .navigationBarTitle("Summary", displayMode: .inline)
        }
    }

    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        return formatter
    }()

    private let currencyFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        return formatter
    }()
}

struct InvestmentChart: View {
    var investment: InvestmentAccount

    var body: some View {
        Chart {
            ForEach(investment.values.sorted(by: { $0.date < $1.date }), id: \.self) { value in
                LineMark(
                    x: .value("Date", value.date),
                    y: .value("Value", value.value)
                )
            }
        }
    }
}

struct SummaryView_Previews: PreviewProvider {
    static var previews: some View {
        SummaryView()
    }
}
