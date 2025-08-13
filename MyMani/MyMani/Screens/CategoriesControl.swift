//
//  CategoriesControl.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import SwiftUI
import SwiftData

struct CategoriesControl: View {
    @Environment(\.modelContext) var modelContext
    
    @State var addCategory: Bool = false
    @State var editCategory: Category?
    
    @Query var categoriesList: [Category]
//    var categoriesList: [Category] = [
//        Category(name: "Casa", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .casa),
//        Category(name: "Estudos", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .estudos),
//        Category(name: "Gastronomia", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .gastronomia),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//        Category(name: "Hobbies", details: "teste", startAmount: 125, limitAmount: 156.98, categoryType: .hobbies),
//    ]
    
    var body: some View {
        
        VStack(spacing: 0) {
            HeaderView()
            MonthChanger()
                .padding()
            
            if categoriesList.isEmpty {
                VStack (spacing: 26) {
                    EmptyState(message: "Experimente adicionar uma categoria\natravés do botão abaixo!")
                    AddThingsButton(addCategory: $addCategory, title: "Adicionar categoria")
                }
                .padding()
            } else {
                VStack (spacing: 18) {
                    AddThingsButton(addCategory: $addCategory, title: "Adicionar categoria")
                    
                    List {
                        ForEach(categoriesList) { category in
                            NavigationLink(destination: CategoyDetails(category: category)) {
                                CategoryView(category: category)
                            }
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        modelContext.delete(category)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                                .listRowSeparator(.hidden)
                        }
                    }
                    .listStyle(.plain)
                    .background(Color.backgroundPrimary)
                    .clipShape(
                        RoundedCornerShape(radius: 12, corners: [.topLeft, .topRight])
                    )
                    .overlay(
                        TopSidesBorder(color: .gray, lineWidth: 1, cornerRadius: 12)
                    )

                    .ignoresSafeArea(edges: .bottom)
                }
                .padding(.horizontal)
            }
            Spacer()
        }
        .background(.backgroundSecondary)
        .ignoresSafeArea(edges: .top)
        
    }
}

#Preview {
    TabBar()
}
