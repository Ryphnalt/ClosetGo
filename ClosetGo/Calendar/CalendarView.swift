//
//  CalendarView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct CalendarView: View {
    @StateObject private var wardrobeViewModel = WardrobeViewModel()
    @StateObject private var outfitViewModel: OutfitViewModel
    @StateObject private var viewModel: CalendarViewModel
    
    @State private var showAddRecord = false
    @State private var showDayDetail = false
    
    init() {
        let sharedWardrobeViewModel = WardrobeViewModel()
        _wardrobeViewModel = StateObject(wrappedValue: sharedWardrobeViewModel)
        
        let sharedOutfitViewModel = OutfitViewModel(wardrobeViewModel: sharedWardrobeViewModel)
        _outfitViewModel = StateObject(wrappedValue: sharedOutfitViewModel)
        
        _viewModel = StateObject(wrappedValue: CalendarViewModel(outfitViewModel: sharedOutfitViewModel))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                VStack(spacing: 0) {
                    // Month navigation
                    HStack {
                        Button(action: {
                            viewModel.moveToPreviousMonth()
                        }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(ColorTheme.primary)
                        }
                        
                        Spacer()
                        
                        Text(viewModel.monthYearString)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(ColorTheme.textPrimary)
                        
                        Spacer()
                        
                        Button(action: {
                            viewModel.moveToNextMonth()
                        }) {
                            Image(systemName: "chevron.right")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(ColorTheme.primary)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    
                    // Calendar grid
                    ScrollView {
                        CalendarGrid(viewModel: viewModel)
                            .padding(.bottom, 100) // Space for floating button
                    }
                }
                
                // Floating action button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: {
                            viewModel.selectedDate = Date()
                            showAddRecord = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "plus")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("記錄今日穿搭")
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
            .navigationTitle("穿搭日曆")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        viewModel.moveToToday()
                    }) {
                        Text("今天")
                            .foregroundColor(ColorTheme.primary)
                    }
                }
            }
            .sheet(isPresented: $showAddRecord) {
                AddEditOutfitRecordView(
                    viewModel: viewModel,
                    outfitViewModel: outfitViewModel,
                    wardrobeViewModel: wardrobeViewModel
                )
            }
            .onChange(of: viewModel.selectedDate) { _ in
                showDayDetail = true
            }
            .sheet(isPresented: $showDayDetail) {
                DayDetailView(
                    date: viewModel.selectedDate,
                    record: viewModel.getRecord(for: viewModel.selectedDate),
                    viewModel: viewModel,
                    outfitViewModel: outfitViewModel,
                    wardrobeViewModel: wardrobeViewModel
                )
            }
        }
    }
}

struct CalendarView_Previews: PreviewProvider {
    static var previews: some View {
        CalendarView()
    }
}
