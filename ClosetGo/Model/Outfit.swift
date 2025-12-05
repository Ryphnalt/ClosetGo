//
//  Outfit.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation

struct Outfit: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String?
    var itemIds: [UUID]
    var season: Season?
    var isFavorite: Bool
    var createdAt: Date
    
    init(
        id: UUID = UUID(),
        name: String,
        description: String? = nil,
        itemIds: [UUID] = [],
        season: Season? = nil,
        isFavorite: Bool = false,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.itemIds = itemIds
        self.season = season
        self.isFavorite = isFavorite
        self.createdAt = createdAt
    }
}
