//
//  HeaderView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 11/08/25.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        VStack {
            Spacer(minLength: 77)
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Bom dia Richard!")
                        .font(.system(.title3, weight: .semibold))
                        .foregroundStyle(.white)
                    Text("Novo dia, nova economia.")
                        .font(.system(.title3, weight: .medium))
                        .foregroundStyle(.white)
                }
                
                Spacer()
                
                Image(.profile)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
            }
            Spacer(minLength: 33)
        }
        .padding()
        .frame(height: 174)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.green)
        )
    }
}

#Preview {
    HeaderView()
}
