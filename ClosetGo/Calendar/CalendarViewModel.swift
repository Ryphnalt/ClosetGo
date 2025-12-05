//
//  CalendarViewModel.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation
import SwiftUI

class CalendarViewModel: ObservableObject {
    @Published var outfitRecords: [OutfitRecord] = []
    @Published var selectedDate: Date = Date()
    @Published var currentMonth: Date = Date()
    
    private let mockDataService = MockDataService.shared
    var outfitViewModel: OutfitViewModel
    
    init(outfitViewModel: OutfitViewModel) {
        self.outfitViewModel = outfitViewModel
        loadData()
    }
    
    // MARK: - Data Loading
    func loadData() {
        outfitRecords = mockDataService.getMockOutfitRecords()
    }
    
    // MARK: - Date Helpers
    var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年 M月"
        formatter.locale = Locale(identifier: "zh_TW")
        return formatter.string(from: currentMonth)
    }
    
    func moveToNextMonth() {
        if let nextMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth) {
            currentMonth = nextMonth
        }
    }
    
    func moveToPreviousMonth() {
        if let prevMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth) {
            currentMonth = prevMonth
        }
    }
    
    func moveToToday() {
        currentMonth = Date()
        selectedDate = Date()
    }
    
    // MARK: - Record Management
    func getRecord(for date: Date) -> OutfitRecord? {
        let targetDate = Calendar.current.startOfDay(for: date)
        return outfitRecords.first { Calendar.current.startOfDay(for: $0.date) == targetDate }
    }
    
    func hasRecord(for date: Date) -> Bool {
        getRecord(for: date) != nil
    }
    
    func addRecord(_ record: OutfitRecord) {
        // Remove existing record for the same date if any
        let targetDate = Calendar.current.startOfDay(for: record.date)
        outfitRecords.removeAll { Calendar.current.startOfDay(for: $0.date) == targetDate }
        
        outfitRecords.append(record)
    }
    
    func updateRecord(_ record: OutfitRecord) {
        if let index = outfitRecords.firstIndex(where: { $0.id == record.id }) {
            outfitRecords[index] = record
        }
    }
    
    func deleteRecord(_ record: OutfitRecord) {
        outfitRecords.removeAll { $0.id == record.id }
    }
    
    func getRecordsForMonth(_ date: Date) -> [OutfitRecord] {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: date)
        
        return outfitRecords.filter { record in
            let recordComponents = calendar.dateComponents([.year, .month], from: record.date)
            return recordComponents.year == components.year && recordComponents.month == components.month
        }
    }
    
    // MARK: - Helper Methods
    func getOutfit(for record: OutfitRecord) -> Outfit? {
        return outfitViewModel.outfits.first { $0.id == record.outfitId }
    }
    
    // Get all days to display in calendar grid
    func getDaysInMonth(_ date: Date) -> [Date] {
        let calendar = Calendar.current
        
        // Get first day of month
        let components = calendar.dateComponents([.year, .month], from: date)
        guard let firstDayOfMonth = calendar.date(from: components) else { return [] }
        
        // Get the weekday of first day (1 = Sunday, 7 = Saturday)
        let firstWeekday = calendar.component(.weekday, from: firstDayOfMonth)
        
        // Calculate start date (may be from previous month)
        let daysFromPreviousMonth = firstWeekday - 1
        guard let startDate = calendar.date(byAdding: .day, value: -daysFromPreviousMonth, to: firstDayOfMonth) else { return [] }
        
        // Generate 42 days (6 weeks) to fill the grid
        var days: [Date] = []
        for i in 0..<42 {
            if let day = calendar.date(byAdding: .day, value: i, to: startDate) {
                days.append(day)
            }
        }
        
        return days
    }
    
    func isDateInCurrentMonth(_ date: Date) -> Bool {
        let calendar = Calendar.current
        let dateComponents = calendar.dateComponents([.year, .month], from: date)
        let currentComponents = calendar.dateComponents([.year, .month], from: currentMonth)
        
        return dateComponents.year == currentComponents.year && dateComponents.month == currentComponents.month
    }
    
    func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }
    
    func isSameDay(_ date1: Date, _ date2: Date) -> Bool {
        Calendar.current.isDate(date1, inSameDayAs: date2)
    }
}
