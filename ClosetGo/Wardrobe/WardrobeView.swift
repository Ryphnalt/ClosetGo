//
//  WardrobeView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct WardrobeView: View {
    @StateObject private var viewModel = WardrobeViewModel()
    @State private var showAddItem = false
    @State private var showAddCategory = false
    @State private var newCategoryName = ""
    @State private var selectedItem: ClothingItem?
    @State private var showDetail = false
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                ColorTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search bar
                    HStack {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(ColorTheme.textSecondary)
                            
                            TextField("搜尋衣物、品牌...", text: $viewModel.searchText)
                                .textFieldStyle(PlainTextFieldStyle())
                        }
                        .padding(12)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: ColorTheme.shadow, radius: 2, x: 0, y: 1)
                        
                        // Filter button (future feature)
                        Button(action: {}) {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 24))
                                .foregroundColor(ColorTheme.primary)
                        }
                    }
                    .padding()
                    
                    // Category filter
                    CategoryFilterView(
                        categories: $viewModel.categories,
                        selectedCategory: $viewModel.selectedCategory,
                        onCategoryTap: { category in
                            viewModel.selectedCategory = category
                        },
                        onAddCategory: {
                            showAddCategory = true
                        }
                    )
                    .padding(.bottom, 12)
                    
                    // Items count
                    HStack {
                        Text("\(viewModel.filteredItems.count) 件衣物")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(ColorTheme.textSecondary)
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                    
                    // Grid view
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(viewModel.filteredItems) { item in
                                ClothingItemCard(
                                    item: item,
                                    onTap: {
                                        selectedItem = item
                                        showDetail = true
                                    },
                                    onFavoriteToggle: {
                                        viewModel.toggleFavorite(item)
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
                
                // Floating add button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: {
                            showAddItem = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "plus")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("新增衣物")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [ColorTheme.primary, ColorTheme.primaryDark]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(30)
                            .shadow(color: ColorTheme.primary.opacity(0.4), radius: 8, x: 0, y: 4)
                        }
                        .padding(.trailing, 20)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("我的衣櫃")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showAddItem) {
                AddEditClothingView(viewModel: viewModel)
            }
            .sheet(isPresented: $showDetail) {
                if let item = selectedItem {
                    ClothingDetailView(item: item, viewModel: viewModel)
                }
            }
            .alert("新增分類", isPresented: $showAddCategory) {
                TextField("分類名稱", text: $newCategoryName)
                Button("取消", role: .cancel) {
                    newCategoryName = ""
                }
                Button("新增") {
                    addNewCategory()
                }
            } message: {
                Text("請輸入新分類的名稱")
            }
        }
    }
    
    private func addNewCategory() {
        guard !newCategoryName.isEmpty else { return }
        let newCategory = Category(
            name: newCategoryName,
            icon: "tag",
            isCustom: true
        )
        viewModel.addCategory(newCategory)
        newCategoryName = ""
    }
}

struct WardrobeView_Previews: PreviewProvider {
    static var previews: some View {
        WardrobeView()
    }
}
