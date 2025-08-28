//
//  CategoryIcon.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 08/08/25.
//

import SwiftUI

struct CatDetailsView: View {
    
    var category: Category
    
    var body: some View {
        VStack (spacing: 32) {
            Image(systemName: category.categoryType.icons)
                .font(.system(size: 48))
                .foregroundStyle(.backgroundPrimary)
                .frame(width: 100, height: 100)
                .background(
                    RoundedRectangle(cornerRadius: 82.5)
                        .foregroundStyle(category.categoryType.color)
                )
            
            VStack(spacing: 16) {
                Text(category.name)
                    .font(.system(.title3, weight: .semibold))
                    .foregroundStyle(.labelPrimary)
                
                VStack (spacing: 8) {
                    
                    GeometryReader { geometry in
                        ZStack (alignment: .leading) {
                            RoundedRectangle(cornerRadius: 32)
                                .foregroundStyle(.gray4)
                            
                            RoundedRectangle(cornerRadius: 12)
                                .frame(width: category.progress * geometry.size.width, height: 30)
                                .foregroundStyle(category.categoryType.color)
                        }
                    }
                    .frame(height: 30)
                    
                    
                    HStack {
                        Text("R$ \(String(format: "%.2f", category.startAmount))")
                            .foregroundStyle(category.categoryType.color)
                            .font(.system(size: 15))
                        
                        Spacer()
                        
                        Text("R$ \(String(format: "%.2f", category.limitAmount))")
                            .foregroundColor(.gray)
                            .font(.system(size: 15))
                    }
                }
            }
        }
    }
}

#Preview {
    CatDetailsView(category: Category(name: "Hobbies", details: "teste", startAmount: 120, limitAmount: 300.0, categoryType: .hobbies))
}
