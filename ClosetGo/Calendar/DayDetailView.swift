//
//  DayDetailView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct DayDetailView: View {
    @Environment(\.dismiss) var dismiss
    let date: Date
    let record: OutfitRecord?
    @ObservedObject var viewModel: CalendarViewModel
    @ObservedObject var outfitViewModel: OutfitViewModel
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false
    @State private var showAddSheet = false
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "M月 d日 (E)"
        formatter.locale = Locale(identifier: "zh_TW")
        return formatter.string(from: date)
    }
    
    var outfit: Outfit? {
        guard let record = record else { return nil }
        return viewModel.getOutfit(for: record)
    }
    
    var clothingItems: [ClothingItem] {
        guard let outfit = outfit else { return [] }
        return outfitViewModel.getClothingItems(for: outfit)
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                if let record = record, let outfit = outfit {
                    // Has record - show outfit details
                    VStack(spacing: 24) {
                        // Date header
                        Text(dateString)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(ColorTheme.textPrimary)
                            .padding(.top, 20)
                        
                        // Outfit preview
                        outfitPreviewSection
                        
                        // Info section
                        VStack(alignment: .leading, spacing: 20) {
                            // Outfit name
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: "tshirt")
                                        .foregroundColor(ColorTheme.primary)
                                    Text("穿搭")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(ColorTheme.textPrimary)
                                }
                                
                                Text(outfit.name)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(ColorTheme.textPrimary)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(ColorTheme.background)
                                    .cornerRadius(12)
                            }
                            
                            // Weather
                            if let weather = record.weather, !weather.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        Image(systemName: "cloud.sun")
                                            .foregroundColor(ColorTheme.primary)
                                        Text("天氣")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(ColorTheme.textPrimary)
                                    }
                                    
                                    Text(weather)
                                        .font(.system(size: 14))
                                        .foregroundColor(ColorTheme.textSecondary)
                                        .padding()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(ColorTheme.background)
                                        .cornerRadius(12)
                                }
                            }
                            
                            // Notes
                            if let notes = record.notes, !notes.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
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
                } else {
                    // No record - show empty state
                    VStack(spacing: 20) {
                        Spacer()
                        
                        Image(systemName: "calendar.badge.plus")
                            .font(.system(size: 60))
                            .foregroundColor(ColorTheme.textSecondary.opacity(0.5))
                        
                        Text(dateString)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(ColorTheme.textPrimary)
                        
                        Text("這天還沒有記錄穿搭")
                            .font(.system(size: 14))
                            .foregroundColor(ColorTheme.textSecondary)
                        
                        Button(action: {
                            showAddSheet = true
                        }) {
                            HStack {
                                Image(systemName: "plus.circle.fill")
                                Text("記錄穿搭")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(ColorTheme.primary)
                            .cornerRadius(24)
                        }
                        .padding(.top, 8)
                        
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .background(Color.white)
            .navigationTitle("詳情")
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
                AddEditOutfitRecordView(
                    viewModel: viewModel,
                    outfitViewModel: outfitViewModel,
                    wardrobeViewModel: wardrobeViewModel,
                    recordToEdit: record
                )
            }
            .sheet(isPresented: $showAddSheet) {
                AddEditOutfitRecordView(
                    viewModel: viewModel,
                    outfitViewModel: outfitViewModel,
                    wardrobeViewModel: wardrobeViewModel
                )
            }
            .alert("確認刪除", isPresented: $showDeleteAlert) {
                Button("取消", role: .cancel) {}
                Button("刪除", role: .destructive) {
                    if let record = record {
                        viewModel.deleteRecord(record)
                    }
                    dismiss()
                }
            } message: {
                Text("確定要刪除這筆記錄嗎？此操作無法復原。")
            }
        }
    }
    
    private var outfitPreviewSection: some View {
        ZStack {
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
            
            VStack(spacing: -30) {
                ForEach(sortedItems) { item in
                    itemLayer(item)
                }
            }
            .padding(.vertical, 20)
        }
        .padding(.horizontal)
    }
    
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
            .frame(width: 120 * scale, height: 95 * scale)
            .overlay(
                Image(systemName: getCategoryIcon(item.categoryName))
                    .font(.system(size: 38 * scale))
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
        case "上衣", "外套": return -8
        case "褲子", "裙子": return 0
        case "鞋子": return 18
        case "配件": return -25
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

struct DayDetailView_Previews: PreviewProvider {
    static var previews: some View {
        DayDetailView(
            date: Date(),
            record: nil,
            viewModel: CalendarViewModel(outfitViewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel())),
            outfitViewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel()),
            wardrobeViewModel: WardrobeViewModel()
        )
    }
}
