//
//  ClothingItemCard.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct ClothingItemCard: View {
    let item: ClothingItem
    let onTap: () -> Void
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                // Image
                ZStack(alignment: .topTrailing) {
                    // Placeholder image with item color
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(hex: item.color).opacity(0.3))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay(
                            CategoryIconView(getCategoryIcon(item.categoryName), size: 40)
                                .foregroundColor(Color(hex: item.color))
                        )
                    
                    // Favorite button
                    Button(action: onFavoriteToggle) {
                        Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(item.isFavorite ? .red : .white)
                            .font(.system(size: 16))
                            .padding(8)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .padding(8)
                }
                
                // Item info
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(ColorTheme.textPrimary)
                        .lineLimit(1)
                    
                    if let brand = item.brand {
                        Text(brand)
                            .font(.system(size: 12))
                            .foregroundColor(ColorTheme.textSecondary)
                            .lineLimit(1)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: item.season.icon)
                            .font(.system(size: 10))
                        Text(item.season.rawValue)
                            .font(.system(size: 10))
                    }
                    .foregroundColor(ColorTheme.primary)
                }
                .padding(.horizontal, 4)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getCategoryIcon(_ categoryName: String) -> String {
        switch categoryName {
        case "上衣": return "👕"
        case "褲子": return "👖"
        case "裙子": return "👗"
        case "鞋子": return "👟"
        case "配件": return "👜"
        default: return "square.grid.2x2"
        }
    }
}

struct ClothingItemCard_Previews: PreviewProvider {
    static var previews: some View {
        let mockItem = ClothingItem(
            name: "白色襯衫",
            categoryId: UUID(),
            categoryName: "上衣",
            color: "FFFFFF",
            season: .allSeasons,
            brand: "UNIQLO",
            imageName: "white_shirt",
            isFavorite: true
        )
        
        ClothingItemCard(
            item: mockItem,
            onTap: {},
            onFavoriteToggle: {}
        )
        .frame(width: 150)
        .padding()
    }
}
