//
//  ContentView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 06/08/25.
//

import SwiftUI

struct TabBar: View {
    
    var body: some View {
        
        TabView {
            Tab("Controle", systemImage: "list.bullet.clipboard.fill") {
                CategoriesControl()
            }
            
            Tab("Overview", systemImage: "chart.bar.xaxis") {
//                NavigationStack {
//                    Overview()
//                }
            }
            
            
            Tab("Perfil", systemImage: "person.fill") {
//                NavigationStack {
//                    Profile()
//                }
            }
        }
    }
}

#Preview {
    TabBar()
}
