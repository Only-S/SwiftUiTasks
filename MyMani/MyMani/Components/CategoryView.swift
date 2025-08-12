//
//  CategoryView.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 11/08/25.
//

import SwiftUI

struct CategoryView: View {
    var category: Category
    
    var body: some View {
        
        HStack(alignment: .top, spacing: 8) {
            
            Image(systemName: category.categoryType.icons)
                .font(.system(size: 20))
                .foregroundStyle(.backgroundPrimary)
                .frame(width: 41, height: 41)
                .background(
                    Circle()
                        .foregroundStyle(category.categoryType.color)
                )
            
            VStack (alignment: .trailing) {
                Text(category.name.capitalized)
                    .foregroundStyle(.labelPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                GeometryReader { geometry in
                    ZStack (alignment: .leading) {
                        RoundedRectangle(cornerRadius: 12)
                            .frame(height: 11)
                            .foregroundStyle(.gray4)
                        
                        RoundedRectangle(cornerRadius: 12)
                            .frame(width: (category.startAmount / category.limitAmount) * geometry.size.width, height: 11)
                            .foregroundStyle(category.categoryType.color)
                    }
                }
                .frame(height: 11)
                
                
                HStack(spacing: 0) {
                    Text("R$")
                        .foregroundStyle(.labelPrimary)
                        .font(.system(.headline, weight: .medium))
                    
                    Text("\(Int(category.startAmount))")
                        .foregroundStyle(.labelPrimary)
                        .font(.system(.headline, weight: .bold))
                    
                    Text("/\(Int(category.limitAmount))")
                        .foregroundStyle(.labelPrimary)
                        .font(.system(.headline, weight: .medium))
                }
            }
            .padding(.horizontal, 12)
        }
//        .padding(.horizontal)
//        .padding(.vertical, 8)
    }
}

#Preview {
    CategoryView(category: Category(name: "hobbies", details: "details", startAmount: 120, limitAmount: 380, categoryType: .hobbies))
}
