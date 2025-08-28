//
//  CategoyDetails.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import SwiftUI

struct CategoryDetails: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @Bindable var category: Category
    @State private var isNavigatingToEdit = false
    
    
    // @Query var entriesList: [Entry] = []
    // Para verificar o emptyState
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
                    
                    .foregroundStyle(.primary)
                    
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.backgroundPrimary))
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
            
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Voltar")
                    }
                }
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Editar") {
                    isNavigatingToEdit = true
                }
            }
        }
        .navigationDestination(isPresented: $isNavigatingToEdit) {
            EditCategoryView(category: category, isEditing: true)
        }
    }
}

#Preview {
    CategoryDetails(category: Category(name: "Hobbies", details: "Teste", startAmount: 400, limitAmount: 1054, categoryType: .hobbies))
}
