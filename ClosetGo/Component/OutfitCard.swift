//
//  OutfitCard.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct OutfitCard: View {
    let outfit: Outfit
    let clothingItems: [ClothingItem]
    let onTap: () -> Void
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                // Outfit preview grid (2x2 showing first 4 items)
                ZStack(alignment: .topTrailing) {
                    outfitPreviewGrid
                    
                    // Favorite button
                    Button(action: onFavoriteToggle) {
                        Image(systemName: outfit.isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(outfit.isFavorite ? .red : .white)
                            .font(.system(size: 16))
                            .padding(8)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .padding(8)
                }
                .aspectRatio(1, contentMode: .fit)
                
                // Outfit info
                VStack(alignment: .leading, spacing: 4) {
                    Text(outfit.name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(ColorTheme.textPrimary)
                        .lineLimit(1)
                    
                    if let season = outfit.season {
                        HStack(spacing: 4) {
                            Image(systemName: season.icon)
                                .font(.system(size: 10))
                            Text(season.rawValue)
                                .font(.system(size: 10))
                        }
                        .foregroundColor(ColorTheme.primary)
                    }
                    
                    Text("\(clothingItems.count) 件單品")
                        .font(.system(size: 10))
                        .foregroundColor(ColorTheme.textSecondary)
                }
                .padding(.horizontal, 4)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var outfitPreviewGrid: some View {
        ZStack {
            // Background gradient
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            ColorTheme.background,
                            Color.white
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            // Layered outfit items
            VStack(spacing: -25) {
                ForEach(sortedItems) { item in
                    itemLayer(item)
                }
            }
            .padding(.vertical, 12)
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
    // Sort items by category for layered display
    private var sortedItems: [ClothingItem] {
        let categoryOrder = ["上衣", "外套", "褲子", "裙子", "鞋子", "配件"]
        let sorted = clothingItems.sorted { item1, item2 in
            let index1 = categoryOrder.firstIndex(of: item1.categoryName) ?? categoryOrder.count
            let index2 = categoryOrder.firstIndex(of: item2.categoryName) ?? categoryOrder.count
            return index1 < index2
        }
        // Limit to first 4 items for card display
        return Array(sorted.prefix(4))
    }
    
    @ViewBuilder
    private func itemLayer(_ item: ClothingItem) -> some View {
        let scale = getScaleForCategory(item.categoryName)
        let offset = getOffsetForCategory(item.categoryName)
        
        RoundedRectangle(cornerRadius: 8)
            .fill(Color(hex: item.color).opacity(0.4))
            .frame(width: 70 * scale, height: 55 * scale)
            .overlay(
                Image(systemName: getCategoryIcon(item.categoryName))
                    .font(.system(size: 22 * scale))
                    .foregroundColor(Color(hex: item.color))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(hex: item.color), lineWidth: 1.5)
            )
            .shadow(color: Color.black.opacity(0.08), radius: 2, x: 0, y: 1)
            .offset(y: offset)
    }
    
    private func getScaleForCategory(_ category: String) -> CGFloat {
        switch category {
        case "上衣", "外套": return 1.0
        case "褲子", "裙子": return 1.1
        case "鞋子": return 0.6
        case "配件": return 0.5
        default: return 0.8
        }
    }
    
    private func getOffsetForCategory(_ category: String) -> CGFloat {
        switch category {
        case "上衣", "外套": return -5
        case "褲子", "裙子": return 0
        case "鞋子": return 10
        case "配件": return -15
        default: return 0
        }
    }
    
    private func getCategoryIcon(_ categoryName: String) -> String {
        switch categoryName {
        case "上衣": return "tshirt"
        case "褲子": return "figure.walk"
        case "裙子": return "figure.dress.line.vertical.figure"
        case "鞋子": return "shoe.2"
        case "配件": return "bag"
        default: return "square.grid.2x2"
        }
    }
}

struct OutfitCard_Previews: PreviewProvider {
    static var previews: some View {
        let mockItems = [
            ClothingItem(name: "白色襯衫", categoryId: UUID(), categoryName: "上衣", color: "FFFFFF", imageName: "shirt"),
            ClothingItem(name: "黑色褲子", categoryId: UUID(), categoryName: "褲子", color: "000000", imageName: "pants"),
            ClothingItem(name: "白色鞋", categoryId: UUID(), categoryName: "鞋子", color: "FFFFFF", imageName: "shoes"),
        ]
        
        let mockOutfit = Outfit(
            name: "休閒穿搭",
            description: "舒適的日常穿搭",
            itemIds: mockItems.map { $0.id },
            season: .allSeasons,
            isFavorite: true
        )
        
        OutfitCard(
            outfit: mockOutfit,
            clothingItems: mockItems,
            onTap: {},
            onFavoriteToggle: {}
        )
        .frame(width: 150)
        .padding()
    }
}
