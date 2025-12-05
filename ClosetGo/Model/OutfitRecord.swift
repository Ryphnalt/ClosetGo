//
//  OutfitRecord.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation

struct OutfitRecord: Identifiable, Hashable {
    var id = UUID()
    var date: Date
    var outfitId: UUID
    var notes: String?
    var weather: String?
    var createdAt: Date
    
    init(id: UUID = UUID(), date: Date, outfitId: UUID, notes: String? = nil, weather: String? = nil, createdAt: Date = Date()) {
        self.id = id
        self.date = date
        self.outfitId = outfitId
        self.notes = notes
        self.weather = weather
        self.createdAt = createdAt
    }
    
    // Helper to get date without time component
    var dateOnly: Date {
        Calendar.current.startOfDay(for: date)
    }
}
