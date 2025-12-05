//
//  ClothingDetailView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct ClothingDetailView: View {
    @Environment(\.dismiss) var dismiss
    let item: ClothingItem
    @ObservedObject var viewModel: WardrobeViewModel
    
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Image section
                    ZStack(alignment: .topTrailing) {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(hex: item.color).opacity(0.3))
                            .frame(height: 400)
                            .overlay(
                                Image(systemName: getCategoryIcon(item.categoryName))
                                    .font(.system(size: 100))
                                    .foregroundColor(Color(hex: item.color))
                            )
                        
                        // Favorite button
                        Button(action: {
                            viewModel.toggleFavorite(item)
                        }) {
                            Image(systemName: item.isFavorite ? "heart.fill" : "heart")
                                .font(.system(size: 24))
                                .foregroundColor(item.isFavorite ? .red : .white)
                                .padding(12)
                                .background(Color.black.opacity(0.3))
                                .clipShape(Circle())
                        }
                        .padding()
                    }
                    .padding(.horizontal)
                    
                    // Info section
                    VStack(alignment: .leading, spacing: 20) {
                        // Name and category
                        VStack(alignment: .leading, spacing: 8) {
                            Text(item.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(ColorTheme.textPrimary)
                            
                            HStack {
                                Image(systemName: getCategoryIcon(item.categoryName))
                                Text(item.categoryName)
                            }
                            .font(.system(size: 16))
                            .foregroundColor(ColorTheme.primary)
                        }
                        
                        Divider()
                        
                        // Details grid
                        VStack(spacing: 16) {
                            if let brand = item.brand {
                                DetailRow(icon: "tag", label: "品牌", value: brand)
                            }
                            
                            if let size = item.size {
                                DetailRow(icon: "ruler", label: "尺寸", value: size)
                            }
                            
                            DetailRow(
                                icon: item.season.icon,
                                label: "季節",
                                value: item.season.rawValue
                            )
                            
                            DetailRow(
                                icon: "paintpalette",
                                label: "顏色",
                                value: "",
                                customContent: {
                                    HStack(spacing: 8) {
                                        Circle()
                                            .fill(Color(hex: item.color))
                                            .frame(width: 24, height: 24)
                                            .overlay(
                                                Circle()
                                                    .stroke(ColorTheme.border, lineWidth: 1)
                                            )
                                        Text("#\(item.color)")
                                            .font(.system(size: 14, design: .monospaced))
                                            .foregroundColor(ColorTheme.textSecondary)
                                    }
                                }
                            )
                            
                            if let purchaseDate = item.purchaseDate {
                                DetailRow(
                                    icon: "calendar",
                                    label: "購買日期",
                                    value: formatDate(purchaseDate)
                                )
                            }
                        }
                        
                        // Notes
                        if let notes = item.notes, !notes.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Divider()
                                
                                HStack {
                                    Image(systemName: "note.text")
                                        .foregroundColor(ColorTheme.primary)
                                    Text("備註")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(ColorTheme.textPrimary)
                                }
                                
                                Text(notes)
                                    .font(.system(size: 14))
                                    .foregroundColor(ColorTheme.textSecondary)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(ColorTheme.background)
                                    .cornerRadius(12)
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
            .background(Color.white)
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
                AddEditClothingView(viewModel: viewModel, itemToEdit: item)
            }
            .alert("確認刪除", isPresented: $showDeleteAlert) {
                Button("取消", role: .cancel) {}
                Button("刪除", role: .destructive) {
                    viewModel.deleteItem(item)
                    dismiss()
                }
            } message: {
                Text("確定要刪除「\(item.name)」嗎？此操作無法復原。")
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
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.locale = Locale(identifier: "zh_TW")
        return formatter.string(from: date)
    }
}

struct DetailRow<Content: View>: View {
    let icon: String
    let label: String
    let value: String
    let customContent: (() -> Content)?
    
    init(icon: String, label: String, value: String, @ViewBuilder customContent: @escaping () -> Content) {
        self.icon = icon
        self.label = label
        self.value = value
        self.customContent = customContent
    }
    
    init(icon: String, label: String, value: String) where Content == EmptyView {
        self.icon = icon
        self.label = label
        self.value = value
        self.customContent = nil
    }
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(ColorTheme.primary)
                .frame(width: 24)
            
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(ColorTheme.textSecondary)
                .frame(width: 80, alignment: .leading)
            
            if let customContent = customContent {
                customContent()
            } else {
                Text(value)
                    .font(.system(size: 14))
                    .foregroundColor(ColorTheme.textPrimary)
            }
            
            Spacer()
        }
    }
}

struct ClothingDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let mockItem = ClothingItem(
            name: "白色襯衫",
            categoryId: UUID(),
            categoryName: "上衣",
            color: "FFFFFF",
            season: .allSeasons,
            brand: "UNIQLO",
            size: "M",
            notes: "基本款白襯衫，百搭",
            imageName: "white_shirt",
            isFavorite: true
        )
        
        ClothingDetailView(item: mockItem, viewModel: WardrobeViewModel())
    }
}
