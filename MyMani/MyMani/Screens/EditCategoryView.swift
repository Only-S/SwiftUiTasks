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
    
    @Bindable var category: Category
    
    @State var showAlert: Bool = false
    @State private var name: String = ""
    @State private var details: String = ""
    @State private var limitAmout: String = ""
    @State private var startAmout: String = ""
    
    var isEditing: Bool
    
    var body: some View {
        VStack {
            Image(systemName: category.categoryType.icons)
                .font(.system(size: 48))
                .foregroundStyle(.backgroundPrimary)
                .frame(width: 100, height: 100)
                .background(
                    RoundedRectangle(cornerRadius: 82.5)
                        .foregroundStyle(category.categoryType.color)
                )
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Identificador")
                        .font(.system(.callout, weight: .semibold))
                    
                    TextField("Dê um nome à categoria", text: $name)
                        .padding(.vertical, 12)
                        .padding(.horizontal)
                        .background(.backgroundTertiary)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.separatorsPrimary , lineWidth: 1)
                        }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Valor Limite")
                        .font(.system(.callout, weight: .semibold))
                    
                    HStack {
                        Text("R$")
                            .foregroundStyle(.gray)
                        TextField("0,00", text: $limitAmout)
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
                        
                        TextField("0,00", text: $startAmout)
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
            .padding([.horizontal])
            .padding(.top, 77)
            .padding(.bottom, 50)
        }
        .background(.backgroundSecondary)
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") {
                    dismiss()
                }
            }
            
            ToolbarItem(placement: .confirmationAction) {
                Button("Salvar") {
                    dismiss()
                }
            }
        }
        .alert("Deletar Categoria", isPresented: $showAlert) {
            Button("Deletar", role: .destructive) {
                modelContext.delete(category)
                dismiss()
            }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Tem certeza que deseja deletar a categoria \"\(category.name)\"? Esta ação não pode ser desfeita.")
        }
    }
}

#Preview {
    EditCategoryView(category: Category(name: "Hobbies", details: "teste", startAmount: 120, limitAmount: 300.0, categoryType: .hobbies), isEditing: false)
}
