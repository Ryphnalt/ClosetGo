//
//  AddEditClothingView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct AddEditClothingView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: WardrobeViewModel
    
    var itemToEdit: ClothingItem?
    
    @State private var name: String = ""
    @State private var selectedCategory: Category?
    @State private var selectedColor: Color = .white
    @State private var selectedSeason: Season = .allSeasons
    @State private var brand: String = ""
    @State private var size: String = ""
    @State private var notes: String = ""
    @State private var showImagePicker = false
    
    var isEditing: Bool {
        itemToEdit != nil
    }
    
    var body: some View {
        NavigationView {
            Form {
                // Photo section
                Section {
                    Button(action: {
                        showImagePicker = true
                    }) {
                        VStack(spacing: 12) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selectedColor.opacity(0.3))
                                    .frame(height: 200)
                                
                                VStack(spacing: 8) {
                                    Image(systemName: "photo.on.rectangle.angled")
                                        .font(.system(size: 40))
                                        .foregroundColor(ColorTheme.primary)
                                    Text("點擊上傳照片")
                                        .font(.system(size: 14))
                                        .foregroundColor(ColorTheme.textSecondary)
                                }
                            }
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                } header: {
                    Text("照片")
                }
                
                // Basic info
                Section {
                    TextField("衣物名稱", text: $name)
                    
                    Picker("分類", selection: $selectedCategory) {
                        ForEach(viewModel.categories.filter { $0.name != "全部" }) { category in
                            HStack {
                                CategoryIconView(category.icon)
                                Text(category.name)
                            }
                            .tag(category as Category?)
                        }
                    }
                    
                    TextField("品牌（選填）", text: $brand)
                    TextField("尺寸（選填）", text: $size)
                } header: {
                    Text("基本資訊")
                }
                
                // Details
                Section {
                    // Color picker
                    HStack {
                        Text("顏色")
                        Spacer()
                        ColorPicker("", selection: $selectedColor, supportsOpacity: false)
                            .labelsHidden()
                    }
                    
                    // Season picker
                    Picker("季節", selection: $selectedSeason) {
                        ForEach(Season.allCases, id: \.self) { season in
                            HStack {
                                Image(systemName: season.icon)
                                Text(season.rawValue)
                            }
                            .tag(season)
                        }
                    }
                } header: {
                    Text("詳細資訊")
                }
                
                // Notes
                Section {
                    TextEditor(text: $notes)
                        .frame(minHeight: 100)
                } header: {
                    Text("備註")
                }
            }
            .navigationTitle(isEditing ? "編輯衣物" : "新增衣物")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("儲存") {
                        saveItem()
                    }
                    .disabled(name.isEmpty || selectedCategory == nil)
                    .fontWeight(.semibold)
                    .foregroundColor(ColorTheme.primary)
                }
            }
            .onAppear {
                loadItemData()
            }
            .alert("選擇照片", isPresented: $showImagePicker) {
                Button("從相簿選擇") {
                    // Mock: In real app, would open photo picker
                }
                Button("拍照") {
                    // Mock: In real app, would open camera
                }
                Button("取消", role: .cancel) {}
            }
        }
    }
    
    private func loadItemData() {
        if let item = itemToEdit {
            name = item.name
            selectedCategory = viewModel.categories.first { $0.id == item.categoryId }
            selectedColor = Color(hex: item.color)
            selectedSeason = item.season
            brand = item.brand ?? ""
            size = item.size ?? ""
            notes = item.notes ?? ""
        } else {
            // Set default category
            selectedCategory = viewModel.categories.first { $0.name != "全部" }
        }
    }
    
    private func saveItem() {
        guard let category = selectedCategory else { return }
        
        let colorHex = selectedColor.toHex() ?? "FFFFFF"
        
        if let existingItem = itemToEdit {
            // Update existing item
            let updatedItem = ClothingItem(
                id: existingItem.id,
                name: name,
                categoryId: category.id,
                categoryName: category.name,
                color: colorHex,
                season: selectedSeason,
                brand: brand.isEmpty ? nil : brand,
                size: size.isEmpty ? nil : size,
                notes: notes.isEmpty ? nil : notes,
                imageName: existingItem.imageName,
                isFavorite: existingItem.isFavorite
            )
            viewModel.updateItem(updatedItem)
        } else {
            // Create new item
            let newItem = ClothingItem(
                name: name,
                categoryId: category.id,
                categoryName: category.name,
                color: colorHex,
                season: selectedSeason,
                brand: brand.isEmpty ? nil : brand,
                size: size.isEmpty ? nil : size,
                notes: notes.isEmpty ? nil : notes,
                imageName: "placeholder_\(UUID().uuidString)"
            )
            viewModel.addItem(newItem)
        }
        
        dismiss()
    }
}

// Extension to convert Color to hex
extension Color {
    func toHex() -> String? {
        guard let components = UIColor(self).cgColor.components else { return nil }
        
        let r = Float(components[0])
        let g = Float(components[1])
        let b = Float(components[2])
        
        return String(format: "%02lX%02lX%02lX",
                     lroundf(r * 255),
                     lroundf(g * 255),
                     lroundf(b * 255))
    }
}

struct AddEditClothingView_Previews: PreviewProvider {
    static var previews: some View {
        AddEditClothingView(viewModel: WardrobeViewModel())
    }
}
