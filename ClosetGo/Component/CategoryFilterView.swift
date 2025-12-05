//
//  CategoryFilterView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct CategoryFilterView: View {
    @Binding var categories: [Category]
    @Binding var selectedCategory: Category?
    let onCategoryTap: (Category) -> Void
    let onAddCategory: () -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                // Category chips
                ForEach(categories) { category in
                    CategoryChip(
                        category: category,
                        isSelected: selectedCategory?.id == category.id,
                        onTap: {
                            onCategoryTap(category)
                        }
                    )
                }
                
                // Add category button
                Button(action: onAddCategory) {
                    HStack(spacing: 6) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 16))
                        Text("新增")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(ColorTheme.primary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(ColorTheme.primary, lineWidth: 1.5)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.white)
                            )
                    )
                }
            }
            .padding(.horizontal)
        }
    }
}

struct CategoryChip: View {
    let category: Category
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 6) {
                CategoryIconView(category.icon, size: 14)
                Text(category.name)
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

struct CategoryFilterView_Previews: PreviewProvider {
    static var previews: some View {
        CategoryFilterView(
            categories: .constant(Category.defaultCategories),
            selectedCategory: .constant(Category.defaultCategories[0]),
            onCategoryTap: { _ in },
            onAddCategory: {}
        )
        .padding()
        .background(ColorTheme.background)
    }
}
