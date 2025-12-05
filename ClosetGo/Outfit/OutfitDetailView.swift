//
//  OutfitDetailView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct OutfitDetailView: View {
    @Environment(\.dismiss) var dismiss
    let outfit: Outfit
    @ObservedObject var viewModel: OutfitViewModel
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false
    
    var clothingItems: [ClothingItem] {
        viewModel.getClothingItems(for: outfit)
    }
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Outfit preview with all items
                outfitPreviewSection
                    .padding(.top, 20)
                
                // Info section
                VStack(alignment: .leading, spacing: 20) {
                    // Name and season
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(outfit.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(ColorTheme.textPrimary)
                            
                            Spacer()
                            
                            Button(action: {
                                viewModel.toggleFavorite(outfit)
                            }) {
                                Image(systemName: outfit.isFavorite ? "heart.fill" : "heart")
                                    .font(.system(size: 24))
                                    .foregroundColor(outfit.isFavorite ? .red : ColorTheme.textSecondary)
                            }
                        }
                        
                        if let season = outfit.season {
                            HStack {
                                Image(systemName: season.icon)
                                Text(season.rawValue)
                            }
                            .font(.system(size: 16))
                            .foregroundColor(ColorTheme.primary)
                        }
                    }
                    
                    Divider()
                    
                    // Description
                    if let description = outfit.description, !description.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "text.alignleft")
                                    .foregroundColor(ColorTheme.primary)
                                Text("描述")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(ColorTheme.textPrimary)
                            }
                            
                            Text(description)
                                .font(.system(size: 14))
                                .foregroundColor(ColorTheme.textSecondary)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(ColorTheme.background)
                                .cornerRadius(12)
                        }
                        
                        Divider()
                    }
                    
                    // Clothing items
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "tshirt")
                                .foregroundColor(ColorTheme.primary)
                            Text("單品列表")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(ColorTheme.textPrimary)
                            Spacer()
                            Text("\(clothingItems.count) 件")
                                .font(.system(size: 14))
                                .foregroundColor(ColorTheme.textSecondary)
                        }
                        
                        if clothingItems.isEmpty {
                            Text("沒有單品")
                                .font(.system(size: 14))
                                .foregroundColor(ColorTheme.textSecondary)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            LazyVGrid(columns: columns, spacing: 12) {
                                ForEach(clothingItems) { item in
                                    OutfitItemCard(item: item)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
                
                // Action buttons
                VStack(spacing: 12) {
                    Button(action: {
                        showEditSheet = true
                    }) {
                        HStack {
                            Image(systemName: "pencil")
                            Text("編輯")
                        }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(ColorTheme.primary)
                        .cornerRadius(12)
                    }
                    
                    Button(action: {
                        showDeleteAlert = true
                    }) {
                        HStack {
                            Image(systemName: "trash")
                            Text("刪除")
                        }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .background(ColorTheme.background)
        .navigationTitle("穿搭詳情")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("完成") {
                    dismiss()
                }
                .foregroundColor(ColorTheme.primary)
            }
        }
        .sheet(isPresented: $showEditSheet) {
            AddEditOutfitView(
                viewModel: viewModel,
                wardrobeViewModel: wardrobeViewModel,
                outfitToEdit: outfit
            )
        }
        .alert("確認刪除", isPresented: $showDeleteAlert) {
            Button("取消", role: .cancel) {}
            Button("刪除", role: .destructive) {
                viewModel.deleteOutfit(outfit)
                dismiss()
            }
        } message: {
            Text("確定要刪除「\(outfit.name)」嗎？此操作無法復原。")
        }
    }
    
    private var outfitPreviewSection: some View {
        ZStack {
            // Background gradient
            RoundedRectangle(cornerRadius: 16)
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
                .frame(height: 350)
            
            // Layered outfit items
            VStack(spacing: -35) {
                ForEach(sortedItems) { item in
                    itemLayer(item)
                }
            }
            .padding(.vertical, 20)
        }
        .padding(.horizontal)
    }
    
    // Sort items by category for layered display
    private var sortedItems: [ClothingItem] {
        let categoryOrder = ["上衣", "外套", "褲子", "裙子", "鞋子", "配件"]
        return clothingItems.sorted { item1, item2 in
            let index1 = categoryOrder.firstIndex(of: item1.categoryName) ?? categoryOrder.count
            let index2 = categoryOrder.firstIndex(of: item2.categoryName) ?? categoryOrder.count
            return index1 < index2
        }
    }
    
    @ViewBuilder
    private func itemLayer(_ item: ClothingItem) -> some View {
        let scale = getScaleForCategory(item.categoryName)
        let offset = getOffsetForCategory(item.categoryName)
        
        RoundedRectangle(cornerRadius: 12)
            .fill(Color(hex: item.color).opacity(0.4))
            .frame(width: 140 * scale, height: 110 * scale)
            .overlay(
                Image(systemName: getCategoryIcon(item.categoryName))
                    .font(.system(size: 45 * scale))
                    .foregroundColor(Color(hex: item.color))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(hex: item.color), lineWidth: 2)
            )
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
            .offset(y: offset)
    }
    
    private func getScaleForCategory(_ category: String) -> CGFloat {
        switch category {
        case "上衣", "外套": return 1.0
        case "褲子", "裙子": return 1.1
        case "鞋子": return 0.7
        case "配件": return 0.6
        default: return 0.8
        }
    }
    
    private func getOffsetForCategory(_ category: String) -> CGFloat {
        switch category {
        case "上衣", "外套": return -10
        case "褲子", "裙子": return 0
        case "鞋子": return 20
        case "配件": return -30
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

struct OutfitItemCard: View {
    let item: ClothingItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(hex: item.color).opacity(0.3))
                .aspectRatio(1, contentMode: .fit)
                .overlay(
                    Image(systemName: getCategoryIcon(item.categoryName))
                        .font(.system(size: 30))
                        .foregroundColor(Color(hex: item.color))
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(ColorTheme.textPrimary)
                    .lineLimit(1)
                
                Text(item.categoryName)
                    .font(.system(size: 10))
                    .foregroundColor(ColorTheme.textSecondary)
            }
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

struct OutfitDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let mockItems = [
            ClothingItem(name: "白色襯衫", categoryId: UUID(), categoryName: "上衣", color: "FFFFFF", imageName: "shirt"),
            ClothingItem(name: "黑色褲子", categoryId: UUID(), categoryName: "褲子", color: "000000", imageName: "pants"),
        ]
        
        let mockOutfit = Outfit(
            name: "休閒穿搭",
            description: "舒適的日常穿搭",
            itemIds: mockItems.map { $0.id },
            season: .allSeasons,
            isFavorite: true
        )
        
        OutfitDetailView(
            outfit: mockOutfit,
            viewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel()),
            wardrobeViewModel: WardrobeViewModel()
        )
    }
}
