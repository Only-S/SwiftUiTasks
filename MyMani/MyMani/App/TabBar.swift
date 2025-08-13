//
//  TabBar.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 06/08/25.
//

import SwiftUI

struct TabBar: View {
    
    var body: some View {
        
        TabView {
            Tab("Controle", systemImage: "list.bullet.clipboard.fill") {
                NavigationStack {
                    CategoriesControl()
                }
            }
            
            Tab("Overview", systemImage: "chart.bar.xaxis") {
                // TODO: Implementar layout e lógica da tela de overview de dados.
            }
            
            
            Tab("Perfil", systemImage: "person.fill") {
                // TODO: Implementar layout e lógica da tela de perfil.
            }
        }
    }
}

#Preview {
    TabBar()
}
