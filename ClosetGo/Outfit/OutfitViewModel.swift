//
//  OutfitViewModel.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation
import SwiftUI

class OutfitViewModel: ObservableObject {
    @Published var outfits: [Outfit] = []
    @Published var searchText: String = ""
    @Published var selectedSeason: Season?
    
    private let mockDataService = MockDataService.shared
    var wardrobeViewModel: WardrobeViewModel
    
    init(wardrobeViewModel: WardrobeViewModel) {
        self.wardrobeViewModel = wardrobeViewModel
        loadData()
    }
    
    // MARK: - Data Loading
    func loadData() {
        outfits = mockDataService.getMockOutfits()
    }
    
    // MARK: - Filtered Outfits
    var filteredOutfits: [Outfit] {
        var filtered = outfits
        
        // Filter by season
        if let season = selectedSeason {
            filtered = filtered.filter { $0.season == season }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            filtered = filtered.filter { outfit in
                outfit.name.localizedCaseInsensitiveContains(searchText) ||
                outfit.description?.localizedCaseInsensitiveContains(searchText) ?? false
            }
        }
        
        return filtered
    }
    
    // MARK: - CRUD Operations
    func addOutfit(_ outfit: Outfit) {
        outfits.append(outfit)
    }
    
    func updateOutfit(_ outfit: Outfit) {
        if let index = outfits.firstIndex(where: { $0.id == outfit.id }) {
            outfits[index] = outfit
        }
    }
    
    func deleteOutfit(_ outfit: Outfit) {
        outfits.removeAll { $0.id == outfit.id }
    }
    
    func toggleFavorite(_ outfit: Outfit) {
        if let index = outfits.firstIndex(where: { $0.id == outfit.id }) {
            outfits[index].isFavorite.toggle()
        }
    }
    
    // MARK: - Helper Methods
    func getClothingItems(for outfit: Outfit) -> [ClothingItem] {
        return wardrobeViewModel.clothingItems.filter { item in
            outfit.itemIds.contains(item.id)
        }
    }
    
    var favoriteOutfits: [Outfit] {
        outfits.filter { $0.isFavorite }
    }
}
