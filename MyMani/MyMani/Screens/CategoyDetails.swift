//
//  CategoyDetails.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import SwiftUI

struct CategoyDetails: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    //    modelContext.insert(Entry(name: "Xis maromba", details: "pra ficar mosntruoso", amount: -55, date: Date()))
    
    @State var category: Category
    @State private var isNavigatingToEdit = false
    
    //    var entriesList: [Entry] = []
    var entriesList: [Entry] = [
        Entry(name: "Xis maromba", details: "pra ficar mosntruoso", amount: -55, date: Date()),
        Entry(name: "Pizzaria Armagio", details: "", amount: -180, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -22.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -10.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -12.50, date: Date()),
        Entry(name: "Kalzone", details: "", amount: -9.50, date: Date()),
        
    ]
    
    
    var body: some View {
        VStack (spacing: 22) {
            CatDetailsView(category: category)
            
            VStack {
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
                    .padding(.top, 77)
                    .padding(.bottom, 50)
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .background(
            Color(.backgroundSecondary)
        )
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            // Botão Voltar
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Voltar")
                    }
                }
            }
            
            // Botão Editar
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Editar") {
                    isNavigatingToEdit = true
                }
            }
        }
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $isNavigatingToEdit) {
            // O destino da navegação: a sua EditCategoryView
            EditCategoryView(category: category, isEditing: false)
        }
    }
}

#Preview {
    CategoyDetails(category: Category(name: "Hobbies", details: "Teste", startAmount: 400, limitAmount: 1054, categoryType: .hobbies))
}
