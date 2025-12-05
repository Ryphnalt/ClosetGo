//
//  OutfitView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct OutfitView: View {
    @StateObject private var wardrobeViewModel = WardrobeViewModel()
    @StateObject private var viewModel: OutfitViewModel
    @State private var showAddOutfit = false
    @State private var selectedOutfit: Outfit?
    @State private var showSeasonFilter = false
    
    init() {
        // Create a single WardrobeViewModel instance to share
        let sharedWardrobeViewModel = WardrobeViewModel()
        _wardrobeViewModel = StateObject(wrappedValue: sharedWardrobeViewModel)
        _viewModel = StateObject(wrappedValue: OutfitViewModel(wardrobeViewModel: sharedWardrobeViewModel))
    }
    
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
                            
                            TextField("搜尋穿搭...", text: $viewModel.searchText)
                                .textFieldStyle(PlainTextFieldStyle())
                        }
                        .padding(12)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: ColorTheme.shadow, radius: 2, x: 0, y: 1)
                        
                        // Season filter button
                        Button(action: {
                            showSeasonFilter = true
                        }) {
                            Image(systemName: viewModel.selectedSeason != nil ? "line.3.horizontal.decrease.circle.fill" : "line.3.horizontal.decrease.circle")
                                .font(.system(size: 24))
                                .foregroundColor(ColorTheme.primary)
                        }
                    }
                    .padding()
                    
                    // Season filter chips
                    if viewModel.selectedSeason != nil {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(Season.allCases, id: \.self) { season in
                                    SeasonChip(
                                        season: season,
                                        isSelected: viewModel.selectedSeason == season,
                                        onTap: {
                                            if viewModel.selectedSeason == season {
                                                viewModel.selectedSeason = nil
                                            } else {
                                                viewModel.selectedSeason = season
                                            }
                                        }
                                    )
                                }
                            }
                            .padding(.horizontal)
                        }
                        .padding(.bottom, 8)
                    }
                    
                    // Outfits count
                    HStack {
                        Text("\(viewModel.filteredOutfits.count) 個穿搭")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(ColorTheme.textSecondary)
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                    
                    // Grid view
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(viewModel.filteredOutfits) { outfit in
                                OutfitCard(
                                    outfit: outfit,
                                    clothingItems: viewModel.getClothingItems(for: outfit),
                                    onTap: {
                                        selectedOutfit = outfit
                                    },
                                    onFavoriteToggle: {
                                        viewModel.toggleFavorite(outfit)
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
                            showAddOutfit = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "plus")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("新增穿搭")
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
            .navigationTitle("我的穿搭")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showAddOutfit) {
                AddEditOutfitView(
                    viewModel: viewModel,
                    wardrobeViewModel: wardrobeViewModel
                )
            }
            .sheet(item: $selectedOutfit) { outfit in
                NavigationView {
                    OutfitDetailView(
                        outfit: outfit,
                        viewModel: viewModel,
                        wardrobeViewModel: wardrobeViewModel
                    )
                }
            }
            .confirmationDialog("選擇季節", isPresented: $showSeasonFilter) {
                Button("全部") {
                    viewModel.selectedSeason = nil
                }
                ForEach(Season.allCases, id: \.self) { season in
                    Button(season.rawValue) {
                        viewModel.selectedSeason = season
                    }
                }
                Button("取消", role: .cancel) {}
            }
        }
    }
}

struct SeasonChip: View {
    let season: Season
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 6) {
                Image(systemName: season.icon)
                    .font(.system(size: 14))
                Text(season.rawValue)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : ColorTheme.primary)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? ColorTheme.primary : Color.white)
                    .shadow(color: ColorTheme.shadow, radius: isSelected ? 4 : 2, x: 0, y: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct OutfitView_Previews: PreviewProvider {
    static var previews: some View {
        OutfitView()
    }
}
