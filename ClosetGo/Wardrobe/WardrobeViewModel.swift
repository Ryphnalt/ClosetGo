//
//  WardrobeViewModel.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation
import SwiftUI

class WardrobeViewModel: ObservableObject {
    @Published var clothingItems: [ClothingItem] = []
    @Published var categories: [Category] = []
    @Published var selectedCategory: Category?
    @Published var searchText: String = ""
    @Published var selectedSeason: Season?
    
    private let mockDataService = MockDataService.shared
    
    init() {
        loadData()
    }
    
    // MARK: - Data Loading
    func loadData() {
        categories = mockDataService.getCategories()
        clothingItems = mockDataService.getMockClothingItems()
        selectedCategory = categories.first // "全部"
    }
    
    // MARK: - Filtered Items
    var filteredItems: [ClothingItem] {
        var items = clothingItems
        
        // Filter by category
        if let category = selectedCategory, category.name != "全部" {
            items = items.filter { $0.categoryName == category.name }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            items = items.filter { item in
                item.name.localizedCaseInsensitiveContains(searchText) ||
                item.brand?.localizedCaseInsensitiveContains(searchText) ?? false ||
                item.notes?.localizedCaseInsensitiveContains(searchText) ?? false
            }
        }
        
        // Filter by season
        if let season = selectedSeason {
            items = items.filter { $0.season == season || $0.season == .allSeasons }
        }
        
        return items
    }
    
    // MARK: - CRUD Operations
    func addItem(_ item: ClothingItem) {
        clothingItems.append(item)
    }
    
    func updateItem(_ item: ClothingItem) {
        if let index = clothingItems.firstIndex(where: { $0.id == item.id }) {
            clothingItems[index] = item
        }
    }
    
    func deleteItem(_ item: ClothingItem) {
        clothingItems.removeAll { $0.id == item.id }
    }
    
    func toggleFavorite(_ item: ClothingItem) {
        if let index = clothingItems.firstIndex(where: { $0.id == item.id }) {
            clothingItems[index].isFavorite.toggle()
        }
    }
    
    // MARK: - Category Management
    func addCategory(_ category: Category) {
        categories.append(category)
    }
    
    func deleteCategory(_ category: Category) {
        guard category.isCustom else { return }
        categories.removeAll { $0.id == category.id }
        // Also remove items in this category
        clothingItems.removeAll { $0.categoryId == category.id }
    }
    
    // MARK: - Statistics
    var totalItems: Int {
        clothingItems.count
    }
    
    var favoriteItems: [ClothingItem] {
        clothingItems.filter { $0.isFavorite }
    }
    
    func itemCount(for category: Category) -> Int {
        if category.name == "全部" {
            return clothingItems.count
        }
        return clothingItems.filter { $0.categoryName == category.name }.count
    }
}
