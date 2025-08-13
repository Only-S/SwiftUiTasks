//
//  AddCategoryView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 12/08/25.
//

import SwiftUI
import SwiftData

struct AddCategoryView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @Bindable var category: Category
    
    @State private var showDeleteAlert = false
    
    // O init() não é mais necessário, pois não estamos copiando dados para o @State.
    
    var body: some View {
        // Usamos NavigationStack para ter a barra de título e os botões.
        NavigationStack {
            VStack {
                ScrollView {
                    VStack(spacing: 16) {
                        Image(systemName: category.categoryType.icons)
                            .font(.system(size: 48))
                            .foregroundStyle(.backgroundPrimary)
                            .frame(width: 100, height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 82.5)
                                    .foregroundStyle(category.categoryType.color)
                            )
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Identificador")
                                .font(.system(.callout, weight: .semibold))
                            
                            // 1. Conectado diretamente à propriedade 'name' da categoria.
                            TextField("Dê um nome à categoria", text: $category.name)
                                .padding(.vertical, 12)
                                .padding(.horizontal)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .foregroundStyle(.backgroundTertiary)
                                )
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Valor Limite")
                                .font(.system(.callout, weight: .semibold))
                            
                            HStack {
                                Text("R$")
                                    .foregroundStyle(.gray)
                                // 2. Helper para conectar um campo de texto (String) a um número (Double).
                                TextField("0,00", text: Binding(
                                    get: {
                                        // Mostra o número formatado com vírgula.
                                        String(format: "%.2f", category.limitAmount).replacingOccurrences(of: ".", with: ",")
                                    },
                                    set: { newText in
                                        // Ao digitar, converte o texto de volta para número.
                                        if let value = Double(newText.replacingOccurrences(of: ",", with: ".")) {
                                            category.limitAmount = value
                                        }
                                    }
                                ))
                                .keyboardType(.decimalPad)
                            }
                            .padding(.vertical, 12)
                            .padding(.horizontal)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.backgroundTertiary)
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Quanto já gastou?")
                                .font(.system(.callout, weight: .semibold))
                            
                            HStack {
                                Text("R$")
                                    .foregroundStyle(.gray)
                                // O mesmo helper para o valor gasto.
                                TextField("0,00", text: Binding(
                                    get: {
                                        String(format: "%.2f", category.startAmount).replacingOccurrences(of: ".", with: ",")
                                    },
                                    set: { newText in
                                        if let value = Double(newText.replacingOccurrences(of: ",", with: ".")) {
                                            category.startAmount = value
                                        }
                                    }
                                ))
                                .keyboardType(.decimalPad)
                            }
                            .padding(.vertical, 12)
                            .padding(.horizontal)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.backgroundTertiary)
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Descrição")
                                .font(.system(.callout, weight: .semibold))
                            
                            // 3. Conectado diretamente à propriedade 'details'.
                            TextField("Adicione aqui uma descrição...", text: $category.details, axis: .vertical)
                                .lineLimit(5...10)
                                .padding(.vertical, 12)
                                .padding(.horizontal)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .foregroundStyle(.backgroundTertiary)
                                )
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                }
                
                Button(role: .destructive) {
                    showDeleteAlert = true // Apenas mostra o alerta de confirmação.
                } label: {
                    HStack {
                        Image(systemName: "trash.fill")
                        Text("Deletar Categoria")
                    }
                    .fontWeight(.semibold)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity)
                }
                .padding([.horizontal, .bottom])
            }
            .background(.backgroundSecondary)
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Editar Categoria")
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
            .alert("Deletar Categoria", isPresented: $showDeleteAlert) {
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
}

#Preview {
    AddCategoryView(category: Category(name: "Hobbies", details: "teste", startAmount: 120, limitAmount: 300.0, categoryType: .hobbies))
}
