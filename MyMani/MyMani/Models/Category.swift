//
//  Category.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Category: Identifiable {
    var id = UUID()
    var name: String
    var details: String
    var startAmount: Double
    var limitAmount: Double
    var categoryType: CategoryTypes
    
    init(name: String, details: String, startAmount: Double, limitAmount: Double, categoryType: CategoryTypes) {
        self.name = name
        self.details = details
        self.startAmount = startAmount
        self.limitAmount = limitAmount
        self.categoryType = categoryType
    }
}

enum CategoryTypes: String, Codable, CaseIterable {
    
    case hobbies = "Hobbies"
    case gastronomia = "Gastronomia"
    case supermercado = "Supermercado"
    case shopping = "Shopping"
    case entretenimento = "Entretenimento"
    case estudos = "Estudos"
    case casa = "Casa"
    case vazio = "Vazio"
    
    var icons: String {
        switch self {
        case .hobbies:
            return "volleyball.fill"
        case .gastronomia:
            return "fork.knife"
        case .supermercado:
            return "cart.fill"
        case .shopping:
            return "bag.fill"
        case .entretenimento:
            return "gamecontroller.fill"
        case .estudos:
            return "book.pages.fill"
        case .casa:
            return "house.fill"
        case .vazio:
            return "photo"
        }
    }
    
    var color: Color {
        switch self {
        case .hobbies:
            return .orange
        case .gastronomia:
            return .red
        case .supermercado:
            return .mint
        case .shopping:
            return .blue
        case .entretenimento:
            return .indigo
        case .estudos:
            return .blue
        case .casa:
            return .brown
        case .vazio:
            return .gray
        }
    }
    
}

extension Category {
    var progress: Double {
        guard limitAmount > 0 else { return 0 }
        return min(startAmount / limitAmount, 1)
    }
}
