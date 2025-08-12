//
//  SwiftUIView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 12/08/25.
//

import SwiftUI

struct EntriesView: View {
    
    var entry: Entry
    
    var body: some View {
        HStack {
            Text(entry.name)
            Spacer()
            Text(entry.amount, format: .currency(code: "BRL"))
                .foregroundColor(entry.amount < 0 ? .red : .green)
        }
    }
}

#Preview {
    EntriesView(entry: Entry(name: "Xis maromba", details: "pra ficar mosntruoso", amount: -55, date: Date()),)
}
