//
//  DayCell.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct DayCell: View {
    let date: Date
    let isInCurrentMonth: Bool
    let isToday: Bool
    let isSelected: Bool
    let hasRecord: Bool
    let onTap: () -> Void
    
    var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: date)
    }
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                Text(dayNumber)
                    .font(.system(size: 16, weight: isToday ? .bold : .regular))
                    .foregroundColor(textColor)
                
                // Indicator dot for days with records
                if hasRecord {
                    Circle()
                        .fill(ColorTheme.primary)
                        .frame(width: 5, height: 5)
                } else {
                    Circle()
                        .fill(Color.clear)
                        .frame(width: 5, height: 5)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(backgroundColor)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(borderColor, lineWidth: isToday ? 2 : 0)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var textColor: Color {
        if !isInCurrentMonth {
            return ColorTheme.textSecondary.opacity(0.4)
        } else if isSelected {
            return .white
        } else {
            return ColorTheme.textPrimary
        }
    }
    
    private var backgroundColor: Color {
        if isSelected {
            return ColorTheme.primary
        } else {
            return Color.clear
        }
    }
    
    private var borderColor: Color {
        if isToday {
            return ColorTheme.primary
        } else {
            return Color.clear
        }
    }
}

struct DayCell_Previews: PreviewProvider {
    static var previews: some View {
        HStack(spacing: 8) {
            DayCell(
                date: Date(),
                isInCurrentMonth: true,
                isToday: true,
                isSelected: false,
                hasRecord: false,
                onTap: {}
            )
            
            DayCell(
                date: Date(),
                isInCurrentMonth: true,
                isToday: false,
                isSelected: true,
                hasRecord: true,
                onTap: {}
            )
            
            DayCell(
                date: Date(),
                isInCurrentMonth: false,
                isToday: false,
                isSelected: false,
                hasRecord: false,
                onTap: {}
            )
        }
        .padding()
    }
}
