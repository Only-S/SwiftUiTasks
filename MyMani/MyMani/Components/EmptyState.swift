//
//  EmptyStateEntry.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 07/08/25.
//

import SwiftUI

struct EmptyState: View {
    
    var message: String
    
    var body: some View {
        VStack(spacing: -21){
            
            Image(.emptyState)
                .resizable()
                .frame(width: 249, height: 200)
            
            VStack(spacing: 16) {
                Text(message)
                    .foregroundStyle(.labelPrimary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .multilineTextAlignment(.center)
                    .font(.system(.callout, weight: .medium))
            }            
        }
    }
}

#Preview {
    EmptyState(message: "Adicionar mensagem aqui")
}
