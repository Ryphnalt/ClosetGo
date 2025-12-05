//
//  AddEditOutfitView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct AddEditOutfitView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: OutfitViewModel
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    var outfitToEdit: Outfit?
    
    @State private var name: String = ""
    @State private var description: String = ""
    @State private var selectedSeason: Season? = nil
    @State private var selectedItemIds: Set<UUID> = []
    
    var isEditing: Bool {
        outfitToEdit != nil
    }
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        NavigationView {
            Form {
                // Basic info
                Section {
                    TextField("穿搭名稱", text: $name)
                    
                    TextField("描述（選填）", text: $description)
                    
                    Picker("季節", selection: $selectedSeason) {
                        Text("不指定").tag(nil as Season?)
                        ForEach(Season.allCases, id: \.self) { season in
                            HStack {
                                Image(systemName: season.icon)
                                Text(season.rawValue)
                            }
                            .tag(season as Season?)
                        }
                    }
                } header: {
                    Text("基本資訊")
                }
                
                // Outfit Preview
                if !selectedItemIds.isEmpty {
                    Section {
                        OutfitPreview(
                            selectedItems: getSelectedItems(),
                            wardrobeViewModel: wardrobeViewModel
                        )
                    } header: {
                        Text("穿搭預覽")
                    }
                }
                
                // Selected items count
                Section {
                    HStack {
                        Text("已選擇")
                        Spacer()
                        Text("\(selectedItemIds.count) 件單品")
                            .foregroundColor(ColorTheme.primary)
                            .fontWeight(.semibold)
                    }
                } header: {
                    Text("選擇單品")
                }
                
                // Item selection grid
                Section {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(wardrobeViewModel.clothingItems) { item in
                                SelectableItemCard(
                                    item: item,
                                    isSelected: selectedItemIds.contains(item.id),
                                    onTap: {
                                        toggleItemSelection(item.id)
                                    }
                                )
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    .frame(height: 400)
                }
            }
            .navigationTitle(isEditing ? "編輯穿搭" : "新增穿搭")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("儲存") {
                        saveOutfit()
                    }
                    .disabled(name.isEmpty || selectedItemIds.isEmpty)
                    .fontWeight(.semibold)
                    .foregroundColor(ColorTheme.primary)
                }
            }
            .onAppear {
                loadOutfitData()
            }
        }
    }
    
    private func loadOutfitData() {
        if let outfit = outfitToEdit {
            name = outfit.name
            description = outfit.description ?? ""
            selectedSeason = outfit.season
            selectedItemIds = Set(outfit.itemIds)
        }
    }
    
    private func toggleItemSelection(_ itemId: UUID) {
        if selectedItemIds.contains(itemId) {
            selectedItemIds.remove(itemId)
        } else {
            selectedItemIds.insert(itemId)
        }
    }
    
    private func getSelectedItems() -> [ClothingItem] {
        return wardrobeViewModel.clothingItems.filter { selectedItemIds.contains($0.id) }
    }
    
    private func saveOutfit() {
        if let existingOutfit = outfitToEdit {
            // Update existing outfit
            let updatedOutfit = Outfit(
                id: existingOutfit.id,
                name: name,
                description: description.isEmpty ? nil : description,
                itemIds: Array(selectedItemIds),
                season: selectedSeason,
                isFavorite: existingOutfit.isFavorite,
                createdAt: existingOutfit.createdAt
            )
            viewModel.updateOutfit(updatedOutfit)
        } else {
            // Create new outfit
            let newOutfit = Outfit(
                name: name,
                description: description.isEmpty ? nil : description,
                itemIds: Array(selectedItemIds),
                season: selectedSeason
            )
            viewModel.addOutfit(newOutfit)
        }
        
        dismiss()
    }
}

// Outfit Preview Component
struct OutfitPreview: View {
    let selectedItems: [ClothingItem]
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                // Background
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
                    .frame(height: 300)
                
                // Layered outfit items
                VStack(spacing: -40) {
                    ForEach(sortedItems) { item in
                        itemLayer(item)
                    }
                }
                .padding(.vertical, 20)
            }
            
            // Item tags
            if !selectedItems.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(selectedItems) { item in
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(Color(hex: item.color))
                                    .frame(width: 8, height: 8)
                                Text(item.name)
                                    .font(.system(size: 11))
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color(hex: item.color).opacity(0.15))
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal, 4)
                }
                .padding(.top, 8)
            }
        }
        .padding(.vertical, 8)
    }
    
    // Sort items by category for layered display
    private var sortedItems: [ClothingItem] {
        let categoryOrder = ["上衣", "外套", "褲子", "裙子", "鞋子", "配件"]
        return selectedItems.sorted { item1, item2 in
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
            .frame(width: 120 * scale, height: 100 * scale)
            .overlay(
                Image(systemName: getCategoryIcon(item.categoryName))
                    .font(.system(size: 35 * scale))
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

struct SelectableItemCard: View {
    let item: ClothingItem
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(hex: item.color).opacity(0.3))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay(
                            Image(systemName: getCategoryIcon(item.categoryName))
                                .font(.system(size: 24))
                                .foregroundColor(Color(hex: item.color))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(isSelected ? ColorTheme.primary : Color.clear, lineWidth: 3)
                        )
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 20))
                            .foregroundColor(ColorTheme.primary)
                            .background(
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 18, height: 18)
                            )
                            .padding(4)
                    }
                }
                
                Text(item.name)
                    .font(.system(size: 10))
                    .foregroundColor(ColorTheme.textPrimary)
                    .lineLimit(1)
            }
        }
        .buttonStyle(PlainButtonStyle())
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

struct AddEditOutfitView_Previews: PreviewProvider {
    static var previews: some View {
        AddEditOutfitView(
            viewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel()),
            wardrobeViewModel: WardrobeViewModel()
        )
    }
}
