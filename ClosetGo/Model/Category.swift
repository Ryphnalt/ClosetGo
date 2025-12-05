//
//  Category.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation

struct Category: Identifiable, Codable, Equatable, Hashable {
    let id: UUID
    var name: String
    var icon: String // SF Symbol name
    var isCustom: Bool
    
    init(id: UUID = UUID(), name: String, icon: String, isCustom: Bool = false) {
        self.id = id
        self.name = name
        self.icon = icon
        self.isCustom = isCustom
    }
    
    // Predefined categories
    static let defaultCategories: [Category] = [
        Category(name: "全部", icon: "square.grid.2x2"),
        Category(name: "上衣", icon: "👕"),
        Category(name: "褲子", icon: "👖"),
        Category(name: "裙子", icon: "👗"),
        Category(name: "鞋子", icon: "👟"),
        Category(name: "配件", icon: "👜"),
    ]
}
