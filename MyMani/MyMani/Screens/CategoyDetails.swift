//
//  CategoyDetails.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import SwiftUI

struct CategoyDetails: View {
    
    var category: Category
    
    var entriesList: [Entry] = [
        Entry(name: "Xis maromba", details: "pra ficar mosntruoso", amount: -55, date: Date()),
        Entry(name: "Pizzaria Armagio", details: "", amount: -180, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -22.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -10.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -12.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -9.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -20, date: Date()),
    ]
    
    var body: some View {
        VStack (spacing: 22) {
            CatDetailsView(category: category)
            VStack (spacing: 77) {
                if entriesList.isEmpty {
                    EmptyState(message: "Adicione os gastos dessa categoria através do botão abaixo!")
                } else {
                    VStack{
                        ScrollView {
                            VStack(spacing: 8) {
                                ForEach(entriesList) { entry in
                                    EntriesView(entry: entry)
                                        .padding(8)
                                    Divider()
                                }
                            }
                            .padding()
                        }
                    }
                    
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                }
                AddThingsButton(addCategory: .constant(false), title: "Adicionar Despesa")
            }
        }
        .padding(.horizontal, 16)
        .background(
            Color(.backgroundSecondary)
        )
    }
}

#Preview {
    CategoyDetails(category: Category(name: "Hobbies", details: "Teste", startAmount: 400, limitAmount: 1054, categoryType: .hobbies))
}
