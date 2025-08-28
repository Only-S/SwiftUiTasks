//
//  CurrencyFormatter.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 28/08/25.
//

import SwiftUI

class CurrencyModel: ObservableObject {
    @Published var rawText = ""
    
    var value: Double {
        (Double(rawText) ?? 0.0) / 100
    }
    
    var formatted: String {
        if rawText.isEmpty || value == 0 {
            return ""
        }
        return String(format: "%.2f", value).replacingOccurrences(of: ".", with: ",")
    }
    
    var binding: Binding<String> {
        Binding<String>(
            get: { self.formatted },
            set: { newValue in
                var digits = newValue.filter { $0.isNumber }
                self.rawText = digits
            }
        )
    }
}
