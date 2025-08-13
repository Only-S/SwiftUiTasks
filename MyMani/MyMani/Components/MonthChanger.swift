//
//  MonthChanger.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 11/08/25.
//

import SwiftUI

struct MonthChanger: View {
    @State private var currentMonth = Date()
    
    var body: some View {
        HStack {
            Button(action: {
                changeMonth(by: -1)
            }) {
                Image(systemName: "chevron.left")
                    .font(.system(.callout, weight: .medium))
                    .foregroundStyle(.labelPrimary)
                    .padding(8)
            }
            
            Spacer()
            
            Text(monthYearString(from: currentMonth))
                .font(.system(.callout, weight: .medium))
                .foregroundStyle(.labelPrimary)
            
            Spacer()
            
            Button(action: {
                changeMonth(by: 1)
            }) {
                Image(systemName: "chevron.right")
                    .font(.system(.callout, weight: .medium))
                    .foregroundStyle(.labelPrimary)
                    .padding(8)
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 20)
//                .fill(Color.backgroundSecondary)
                .stroke(.separatorsPrimary, style: StrokeStyle(lineWidth: 1))
        )
    }
    
    func changeMonth(by value: Int) {
        if let newDate = Calendar.current.date(byAdding: .month, value: value, to: currentMonth) {
            currentMonth = newDate
        }
    }
    
    func monthYearString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "LLLL yyyy"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: date).capitalized
    }
}

#Preview {
    MonthChanger()
}
