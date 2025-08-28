//
//  EditCategoryView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 12/08/25.
//

import SwiftUI
import SwiftData

struct EditCategoryView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @State var showAlert: Bool = false
    @State private var details: String = ""
    @State private var categoryType: CategoryTypes = .vazio
    @State private var limitModel = CurrencyModel()
    @State private var startModel = CurrencyModel()
    
    private var canSave: Bool {
        categoryType != .vazio &&
        limitModel.rawText.trimmingCharacters(in: .whitespacesAndNewlines) != "" &&
        startModel.rawText.trimmingCharacters(in: .whitespacesAndNewlines) != ""
    }
    
    var category: Category?
    var isEditing: Bool
    
    var body: some View {
        VStack {
            Image(systemName: category?.categoryType.icons ?? categoryType.icons)
                .font(.system(size: 48))
                .foregroundStyle(.backgroundPrimary)
                .frame(width: 100, height: 100)
                .background(
                    RoundedRectangle(cornerRadius: 82.5)
                        .foregroundStyle(category?.categoryType.color ?? categoryType.color)
                )
            
            VStack(spacing: 16) {
                VStack(spacing: 8) {
                    Text("Identificador")
                        .font(.system(.callout, weight: .semibold))
                    
                    Picker("Escolha uma categoria", selection: $categoryType) {
                        ForEach(CategoryTypes.allCases.filter { $0 != .vazio }, id: \.self) { type in
                            Label(type.rawValue, systemImage: type.icons)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.backgroundTertiary))
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.separatorsPrimary , lineWidth: 1)
                            .foregroundStyle(Color(.backgroundTertiary))
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Valor Limite")
                        .font(.system(.callout, weight: .semibold))
                    
                    HStack {
                        Text("R$")
                            .foregroundStyle(.gray)
                        TextField("0,00", text: limitModel.binding)
                            .keyboardType(.decimalPad)
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .foregroundStyle(.backgroundTertiary)
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.separatorsPrimary , lineWidth: 1)
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Quanto já gastou?")
                        .font(.system(.callout, weight: .semibold))
                    
                    HStack {
                        Text("R$")
                            .foregroundStyle(.gray)
                        TextField("0,00", text: startModel.binding)
                            .keyboardType(.decimalPad)
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .foregroundStyle(.backgroundTertiary)
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.separatorsPrimary , lineWidth: 1)
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Descrição")
                        .font(.system(.callout, weight: .semibold))
                    
                    TextField("Adicione aqui uma descrição...", text: $details, axis: .vertical)
                        .lineLimit(5...10)
                        .padding(.vertical, 12)
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .foregroundStyle(.backgroundTertiary)
                        )
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.separatorsPrimary , lineWidth: 1)
                        }
                }
            }
            .padding(.horizontal)
            .padding(.top, 19)
            Spacer()
            
            if isEditing {
                Button(role: .destructive) {
                    showAlert = true
                } label: {
                    HStack {
                        Image(systemName: "trash.fill")
                        Text("Deletar Categoria")
                    }
                    .font(.system(.headline, weight: .semibold))
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.backgroundTertiary)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.separatorsPrimary, lineWidth: 1)
                    )
                }
                .padding(.horizontal)
                .padding(.top, 77)
                .padding(.bottom, 50)
            }
        }
        .background(.backgroundSecondary)
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") { dismiss() }
            }
            
            ToolbarItem(placement: .confirmationAction) {
                Button(isEditing ? "Salvar" : "Adicionar") {
                    saveCategory()
                }
                .disabled(!canSave)
                
            }
        }
        .alert("Deletar Categoria", isPresented: $showAlert) {
            Button("Deletar", role: .destructive) {
                if let category = category {
                    modelContext.delete(category)
                    try? modelContext.save()
                    dismiss()
                }
            }
            Button("Cancelar", role: .cancel) {}
        }
        .onAppear { loadCategory() }
    }
    
    private func loadCategory() {
        if let category = category {
            details = category.details
            categoryType = category.categoryType
            if category.limitAmount > 0 { limitModel.rawText = String(Int(category.limitAmount*100)) }
            if category.startAmount > 0 { startModel.rawText = String(Int(category.startAmount*100)) }
        } else {
            details = ""
            categoryType = .vazio
            limitModel.rawText = ""
            startModel.rawText = ""
        }
    }
    
    
    private func saveCategory() {
        if let category = category {
            category.name = categoryType.rawValue
            category.details = details
            category.categoryType = categoryType
            category.limitAmount = limitModel.value
            category.startAmount = startModel.value
        } else {
            let newCategory = Category(
                name: categoryType.rawValue,
                details: details,
                startAmount: startModel.value,
                limitAmount: limitModel.value,
                categoryType: categoryType
            )
            modelContext.insert(newCategory)
        }
        try? modelContext.save()
        dismiss()
    }


}
