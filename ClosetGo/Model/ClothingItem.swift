//
//  ClothingItem.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation
import SwiftUI

struct ClothingItem: Identifiable, Codable {
    let id: UUID
    var name: String
    var categoryId: UUID
    var categoryName: String
    var color: String // Hex color code
    var season: Season
    var brand: String?
    var size: String?
    var purchaseDate: Date?
    var notes: String?
    var imageName: String // For mock data, will be image filename
    var isFavorite: Bool
    
    init(
        id: UUID = UUID(),
        name: String,
        categoryId: UUID,
        categoryName: String,
        color: String = "FFFFFF",
        season: Season = .allSeasons,
        brand: String? = nil,
        size: String? = nil,
        purchaseDate: Date? = nil,
        notes: String? = nil,
        imageName: String,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.name = name
        self.categoryId = categoryId
        self.categoryName = categoryName
        self.color = color
        self.season = season
        self.brand = brand
        self.size = size
        self.purchaseDate = purchaseDate
        self.notes = notes
        self.imageName = imageName
        self.isFavorite = isFavorite
    }
}

enum Season: String, Codable, CaseIterable {
    case spring = "春季"
    case summer = "夏季"
    case autumn = "秋季"
    case winter = "冬季"
    case allSeasons = "四季"
    
    var icon: String {
        switch self {
        case .spring: return "leaf"
        case .summer: return "sun.max"
        case .autumn: return "wind"
        case .winter: return "snowflake"
        case .allSeasons: return "circle.grid.2x2"
        }
    }
}
