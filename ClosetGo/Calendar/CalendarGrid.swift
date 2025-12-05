//
//  CalendarGrid.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct CalendarGrid: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    let weekdays = ["日", "一", "二", "三", "四", "五", "六"]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(spacing: 12) {
            // Weekday headers
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(weekdays, id: \.self) { day in
                    Text(day)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(ColorTheme.textSecondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Calendar days
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(viewModel.getDaysInMonth(viewModel.currentMonth), id: \.self) { date in
                    DayCell(
                        date: date,
                        isInCurrentMonth: viewModel.isDateInCurrentMonth(date),
                        isToday: viewModel.isToday(date),
                        isSelected: viewModel.isSameDay(date, viewModel.selectedDate),
                        hasRecord: viewModel.hasRecord(for: date),
                        onTap: {
                            viewModel.selectedDate = date
                        }
                    )
                }
            }
        }
        .padding()
    }
}

struct CalendarGrid_Previews: PreviewProvider {
    static var previews: some View {
        CalendarGrid(
            viewModel: CalendarViewModel(
                outfitViewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel())
            )
        )
    }
}
