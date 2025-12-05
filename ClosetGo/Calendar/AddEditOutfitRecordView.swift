//
//  AddEditOutfitRecordView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct AddEditOutfitRecordView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: CalendarViewModel
    @ObservedObject var outfitViewModel: OutfitViewModel
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    var recordToEdit: OutfitRecord?
    
    @State private var selectedDate: Date = Date()
    @State private var selectedOutfitId: UUID?
    @State private var notes: String = ""
    @State private var weather: String = ""
    
    var isEditing: Bool {
        recordToEdit != nil
    }
    
    var body: some View {
        NavigationView {
            Form {
                // Date section
                Section {
                    DatePicker("日期", selection: $selectedDate, displayedComponents: .date)
                        .datePickerStyle(.compact)
                } header: {
                    Text("日期")
                }
                
                // Outfit selection
                Section {
                    if let selectedId = selectedOutfitId,
                       let outfit = outfitViewModel.outfits.first(where: { $0.id == selectedId }) {
                        // Selected outfit preview
                        VStack(spacing: 12) {
                            OutfitPreviewMini(
                                outfit: outfit,
                                clothingItems: outfitViewModel.getClothingItems(for: outfit),
                                wardrobeViewModel: wardrobeViewModel
                            )
                            
                            Text(outfit.name)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(ColorTheme.textPrimary)
                        }
                        .padding(.vertical, 8)
                    }
                    
                    // Outfit picker
                    Picker("選擇穿搭", selection: $selectedOutfitId) {
                        Text("未選擇").tag(nil as UUID?)
                        ForEach(outfitViewModel.outfits) { outfit in
                            Text(outfit.name).tag(outfit.id as UUID?)
                        }
                    }
                } header: {
                    Text("穿搭")
                }
                
                // Optional fields
                Section {
                    TextField("天氣（選填）", text: $weather)
                    TextField("備註（選填）", text: $notes)
                } header: {
                    Text("其他資訊")
                }
            }
            .navigationTitle(isEditing ? "編輯記錄" : "新增記錄")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("儲存") {
                        saveRecord()
                    }
                    .disabled(selectedOutfitId == nil)
                    .fontWeight(.semibold)
                    .foregroundColor(ColorTheme.primary)
                }
            }
            .onAppear {
                loadRecordData()
            }
        }
    }
    
    private func loadRecordData() {
        if let record = recordToEdit {
            selectedDate = record.date
            selectedOutfitId = record.outfitId
            notes = record.notes ?? ""
            weather = record.weather ?? ""
        } else {
            selectedDate = viewModel.selectedDate
        }
    }
    
    private func saveRecord() {
        guard let outfitId = selectedOutfitId else { return }
        
        if let existingRecord = recordToEdit {
            let updatedRecord = OutfitRecord(
                id: existingRecord.id,
                date: selectedDate,
                outfitId: outfitId,
                notes: notes.isEmpty ? nil : notes,
                weather: weather.isEmpty ? nil : weather,
                createdAt: existingRecord.createdAt
            )
            viewModel.updateRecord(updatedRecord)
        } else {
            let newRecord = OutfitRecord(
                date: selectedDate,
                outfitId: outfitId,
                notes: notes.isEmpty ? nil : notes,
                weather: weather.isEmpty ? nil : weather
            )
            viewModel.addRecord(newRecord)
        }
        
        dismiss()
    }
}

// Mini outfit preview component
struct OutfitPreviewMini: View {
    let outfit: Outfit
    let clothingItems: [ClothingItem]
    @ObservedObject var wardrobeViewModel: WardrobeViewModel
    
    var body: some View {
        ZStack {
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
                .frame(height: 180)
            
            VStack(spacing: -20) {
                ForEach(sortedItems) { item in
                    itemLayer(item)
                }
            }
            .padding(.vertical, 12)
        }
    }
    
    private var sortedItems: [ClothingItem] {
        let categoryOrder = ["上衣", "外套", "褲子", "裙子", "鞋子", "配件"]
        let sorted = clothingItems.sorted { item1, item2 in
            let index1 = categoryOrder.firstIndex(of: item1.categoryName) ?? categoryOrder.count
            let index2 = categoryOrder.firstIndex(of: item2.categoryName) ?? categoryOrder.count
            return index1 < index2
        }
        return Array(sorted.prefix(4))
    }
    
    @ViewBuilder
    private func itemLayer(_ item: ClothingItem) -> some View {
        let scale = getScaleForCategory(item.categoryName)
        let offset = getOffsetForCategory(item.categoryName)
        
        RoundedRectangle(cornerRadius: 8)
            .fill(Color(hex: item.color).opacity(0.4))
            .frame(width: 60 * scale, height: 50 * scale)
            .overlay(
                Image(systemName: getCategoryIcon(item.categoryName))
                    .font(.system(size: 20 * scale))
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

struct AddEditOutfitRecordView_Previews: PreviewProvider {
    static var previews: some View {
        AddEditOutfitRecordView(
            viewModel: CalendarViewModel(outfitViewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel())),
            outfitViewModel: OutfitViewModel(wardrobeViewModel: WardrobeViewModel()),
            wardrobeViewModel: WardrobeViewModel()
        )
    }
}
