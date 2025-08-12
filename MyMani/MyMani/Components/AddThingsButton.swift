//
//  SwiftUIView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 08/08/25.
//

import SwiftUI

struct AddThingsButton: View {
    
    @Binding var addCategory: Bool
    var title: String
    
    var body: some View {
        
        Button {
            addCategory = true
        } label: {
            HStack {
                Image(systemName: "plus")
                    .font(.system(.callout, weight: .semibold))
                    .foregroundStyle(.white)
                Text(title)
                    .font(.system(.callout, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, maxHeight: 50)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .foregroundStyle(.green)
            )
            
        }
    }
}

#Preview {
    AddThingsButton(addCategory: .constant(false), title: "Adicione um texto aqui")
}
