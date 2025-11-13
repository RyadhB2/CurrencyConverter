//
//  ContentView.swift
//  Interview5
//
//  Created by MAC on 11/11/2025.
//

import SwiftUI

struct CurrencyConverterView: View {
    @State private var firstAmount = "0"
    @State private var secondAmount = "0"
    @State private var firstCurrency: Currency = .euro
    @State private var secondCurrency: Currency = .dollars
    @State private var lastEditedFirstField: Bool = true
    
    var body: some View {
        VStack(spacing: 20) {
            
            HStack {
                TextField("", text: $firstAmount, onEditingChanged: { isEditing in
                    if isEditing {
                        lastEditedFirstField = true
                    }
                })
                .keyboardType(.decimalPad)
                .padding()
                
                Spacer()
                
                Divider()
                    .frame(height: 30)
                
                Picker("", selection: $firstCurrency) {
                    ForEach(Currency.allCases, id: \.self) { currency in
                        Text(currency.name)
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(lastEditedFirstField ? .blue : Color.gray.opacity(0.3), lineWidth: lastEditedFirstField ? 2 : 1)
            )
            .padding()
            
            
            HStack {
                TextField("Amount", text: $secondAmount,onEditingChanged: { isEditing in
                    if isEditing {
                        lastEditedFirstField = false
                    }
                })
                .keyboardType(.decimalPad)
                .padding()
                
                Spacer()
                
                Divider()
                    .frame(height: 30)
                
                Picker("Currency", selection: $secondCurrency) {
                    ForEach(Currency.allCases, id: \.self) { currency in
                        Text(currency.name)
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(!lastEditedFirstField ? .blue : Color.gray.opacity(0.3), lineWidth: !lastEditedFirstField ? 2 : 1)
            )
            .padding()
            
        }
        
        .onChange(of: firstAmount) {
            if lastEditedFirstField {
                convertFirstToSecond()
            }
        }
        .onChange(of: firstCurrency) {
            if lastEditedFirstField {
                convertFirstToSecond()
            } else {
                convertSecondToFirst()
            }
        }
        .onChange(of: secondAmount) {
            if !lastEditedFirstField {
                convertSecondToFirst()
            }
        }
        .onChange(of: secondCurrency) {
            if lastEditedFirstField {
                convertFirstToSecond()
            } else {
                convertSecondToFirst()
            }
        }
    }
    
    private func convert(amount: Double, from: Currency, to: Currency) -> Double {
        let amountInEuro = amount / from.rateToEuro
        return amountInEuro * to.rateToEuro
    }
    
    private func convertFirstToSecond (){
        guard let amount = Double(firstAmount.replacingOccurrences(of: ",", with: ".")), amount > 0 else {
            secondAmount = "Error"
            return
        }
        let converted = convert( amount: amount,from: firstCurrency,to: secondCurrency)
        secondAmount = String(format: "%.2f", converted)
    }
    
    private func convertSecondToFirst (){
        guard let amount = Double(secondAmount.replacingOccurrences(of: ",", with: ".")), amount > 0 else {
            firstAmount = "error"
            return
        }
        let converted = convert( amount: amount,
                                 from: secondCurrency,
                                 to:firstCurrency )
        firstAmount = String(converted)
    }
    
}


enum Currency: String, CaseIterable {
    case euro
    case dollars
    case algerianDinars
    
    var rateToEuro :Double {
        switch self {
        case .euro:
            return 1.0
        case .dollars:
            return 1.16
        case .algerianDinars:
            return 151.1
        }
    }
    
    var name : String {
        switch self {
        case .euro:
            return "Euro"
        case .dollars:
            return "US Dollar"
        case .algerianDinars:
            return  "Algerian Dinar"
        }
    }
    
    var symbol : String {
        switch self {
        case .euro:
            return "€"
        case .dollars:
            return "$"
        case .algerianDinars:
            return  "DZD"
        }
    }
}

#Preview {
    CurrencyConverterView()
}
