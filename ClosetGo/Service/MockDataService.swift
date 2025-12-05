//
//  MockDataService.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import Foundation

class MockDataService {
    static let shared = MockDataService()
    
    private init() {}
    
    // Get predefined categories
    func getCategories() -> [Category] {
        return Category.defaultCategories
    }
    
    // Get mock clothing items
    func getMockClothingItems() -> [ClothingItem] {
        let categories = Category.defaultCategories
        
        // Find category IDs
        let topCategory = categories.first { $0.name == "上衣" }!
        let pantsCategory = categories.first { $0.name == "褲子" }!
        let skirtCategory = categories.first { $0.name == "裙子" }!
        let shoesCategory = categories.first { $0.name == "鞋子" }!
        let accessoryCategory = categories.first { $0.name == "配件" }!
        
        return [
            // Tops
            ClothingItem(
                name: "白色襯衫",
                categoryId: topCategory.id,
                categoryName: topCategory.name,
                color: "FFFFFF",
                season: .allSeasons,
                brand: "UNIQLO",
                size: "M",
                notes: "基本款白襯衫，百搭",
                imageName: "white_shirt",
                isFavorite: true
            ),
            ClothingItem(
                name: "黑色T恤",
                categoryId: topCategory.id,
                categoryName: topCategory.name,
                color: "000000",
                season: .summer,
                brand: "MUJI",
                size: "L",
                notes: "舒適純棉",
                imageName: "black_tshirt"
            ),
            ClothingItem(
                name: "條紋針織衫",
                categoryId: topCategory.id,
                categoryName: topCategory.name,
                color: "8B7AB8",
                season: .autumn,
                brand: "ZARA",
                size: "M",
                notes: "紫色條紋，很有質感",
                imageName: "striped_sweater",
                isFavorite: true
            ),
            ClothingItem(
                name: "牛仔外套",
                categoryId: topCategory.id,
                categoryName: topCategory.name,
                color: "4A5F7F",
                season: .spring,
                brand: "Levi's",
                size: "M",
                notes: "經典牛仔外套",
                imageName: "denim_jacket"
            ),
            
            // Pants
            ClothingItem(
                name: "黑色牛仔褲",
                categoryId: pantsCategory.id,
                categoryName: pantsCategory.name,
                color: "1A1A1A",
                season: .allSeasons,
                brand: "Levi's",
                size: "28",
                notes: "修身款",
                imageName: "black_jeans",
                isFavorite: true
            ),
            ClothingItem(
                name: "卡其色休閒褲",
                categoryId: pantsCategory.id,
                categoryName: pantsCategory.name,
                color: "C3B091",
                season: .allSeasons,
                brand: "UNIQLO",
                size: "29",
                notes: "舒適好穿",
                imageName: "khaki_pants"
            ),
            ClothingItem(
                name: "運動長褲",
                categoryId: pantsCategory.id,
                categoryName: pantsCategory.name,
                color: "2C2C2C",
                season: .winter,
                brand: "Nike",
                size: "M",
                notes: "運動專用",
                imageName: "sport_pants"
            ),
            
            // Skirts
            ClothingItem(
                name: "格紋短裙",
                categoryId: skirtCategory.id,
                categoryName: skirtCategory.name,
                color: "8B4513",
                season: .autumn,
                brand: "ZARA",
                size: "S",
                notes: "復古格紋",
                imageName: "plaid_skirt",
                isFavorite: true
            ),
            ClothingItem(
                name: "白色長裙",
                categoryId: skirtCategory.id,
                categoryName: skirtCategory.name,
                color: "F5F5F5",
                season: .summer,
                brand: "H&M",
                size: "M",
                notes: "度假風",
                imageName: "white_skirt"
            ),
            
            // Shoes
            ClothingItem(
                name: "白色運動鞋",
                categoryId: shoesCategory.id,
                categoryName: shoesCategory.name,
                color: "FFFFFF",
                season: .allSeasons,
                brand: "Nike",
                size: "US 7",
                notes: "Air Force 1",
                imageName: "white_sneakers",
                isFavorite: true
            ),
            ClothingItem(
                name: "黑色皮鞋",
                categoryId: shoesCategory.id,
                categoryName: shoesCategory.name,
                color: "000000",
                season: .allSeasons,
                brand: "Dr. Martens",
                size: "US 7",
                notes: "正式場合",
                imageName: "black_shoes"
            ),
            ClothingItem(
                name: "涼鞋",
                categoryId: shoesCategory.id,
                categoryName: shoesCategory.name,
                color: "D2B48C",
                season: .summer,
                brand: "Birkenstock",
                size: "US 7",
                notes: "夏日必備",
                imageName: "sandals"
            ),
            
            // Accessories
            ClothingItem(
                name: "黑色後背包",
                categoryId: accessoryCategory.id,
                categoryName: accessoryCategory.name,
                color: "000000",
                season: .allSeasons,
                brand: "Herschel",
                notes: "日常使用",
                imageName: "black_backpack",
                isFavorite: true
            ),
            ClothingItem(
                name: "棒球帽",
                categoryId: accessoryCategory.id,
                categoryName: accessoryCategory.name,
                color: "FFFFFF",
                season: .summer,
                brand: "New Era",
                notes: "防曬",
                imageName: "baseball_cap"
            ),
        ]
    }
    
    // Get mock outfits
    func getMockOutfits() -> [Outfit] {
        let clothingItems = getMockClothingItems()
        
        // Helper to find items by name
        func findItem(_ name: String) -> UUID? {
            return clothingItems.first { $0.name == name }?.id
        }
        
        return [
            Outfit(
                name: "休閒日常",
                description: "舒適的日常穿搭，適合逛街和朋友聚會",
                itemIds: [
                    findItem("白色襯衫"),
                    findItem("黑色牛仔褲"),
                    findItem("白色運動鞋"),
                    findItem("黑色後背包")
                ].compactMap { $0 },
                season: .allSeasons,
                isFavorite: true
            ),
            Outfit(
                name: "夏日清爽",
                description: "輕鬆的夏日風格",
                itemIds: [
                    findItem("黑色T恤"),
                    findItem("白色長裙"),
                    findItem("涼鞋"),
                    findItem("棒球帽")
                ].compactMap { $0 },
                season: .summer,
                isFavorite: false
            ),
            Outfit(
                name: "秋季層次",
                description: "有層次感的秋季穿搭",
                itemIds: [
                    findItem("條紋針織衫"),
                    findItem("黑色牛仔褲"),
                    findItem("黑色皮鞋"),
                    findItem("黑色後背包")
                ].compactMap { $0 },
                season: .autumn,
                isFavorite: true
            ),
            Outfit(
                name: "春日出遊",
                description: "輕便舒適的春遊裝扮",
                itemIds: [
                    findItem("牛仔外套"),
                    findItem("白色襯衫"),
                    findItem("卡其色休閒褲"),
                    findItem("白色運動鞋")
                ].compactMap { $0 },
                season: .spring,
                isFavorite: false
            ),
            Outfit(
                name: "優雅約會",
                description: "適合約會的優雅造型",
                itemIds: [
                    findItem("條紋針織衫"),
                    findItem("格紋短裙"),
                    findItem("黑色皮鞋")
                ].compactMap { $0 },
                season: .autumn,
                isFavorite: true
            ),
            Outfit(
                name: "運動風格",
                description: "舒適的運動休閒風",
                itemIds: [
                    findItem("黑色T恤"),
                    findItem("運動長褲"),
                    findItem("白色運動鞋"),
                    findItem("棒球帽")
                ].compactMap { $0 },
                season: .allSeasons,
                isFavorite: false
            ),
        ]
    }
    
    // Get mock outfit records
    func getMockOutfitRecords() -> [OutfitRecord] {
        let outfits = getMockOutfits()
        guard outfits.count >= 3 else { return [] }
        
        let calendar = Calendar.current
        let today = Date()
        
        var records: [OutfitRecord] = []
        
        // Create records for the past 2 weeks
        for daysAgo in 0...13 {
            // Not every day has a record - make it realistic
            if daysAgo % 3 != 0 { // Skip some days
                if let date = calendar.date(byAdding: .day, value: -daysAgo, to: today) {
                    let outfitIndex = daysAgo % outfits.count
                    let outfit = outfits[outfitIndex]
                    
                    let weathers = ["☀️ 晴朗", "⛅️ 多雲", "🌧 下雨", "❄️ 寒冷", nil]
                    let notes = [
                        "今天很舒適",
                        "適合這個天氣",
                        "很滿意這套穿搭",
                        nil,
                        "朋友說好看",
                        nil
                    ]
                    
                    let record = OutfitRecord(
                        date: date,
                        outfitId: outfit.id,
                        notes: notes[daysAgo % notes.count],
                        weather: weathers[daysAgo % weathers.count]
                    )
                    
                    records.append(record)
                }
            }
        }
        
        return records
    }
}

