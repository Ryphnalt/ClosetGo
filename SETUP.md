# 將新檔案加入 Xcode 專案

## 方法 1: 使用 Xcode GUI（推薦）

### 步驟：

1. **開啟 Xcode 專案**
   ```bash
   open /Users/mars/Desktop/Swift/Closet/Closet.xcodeproj
   ```

2. **加入資料夾到專案**
   - 在左側專案導覽器中，右鍵點擊 `Closet` 資料夾
   - 選擇 `Add Files to "Closet"...`
   - 導航到 `/Users/mars/Desktop/Swift/Closet/Closet/`
   - 選擇以下資料夾（按住 Cmd 可多選）：
     - `Theme`
     - `Models`
     - `ViewModels`
     - `Services`
     - `Views`
   - ✅ 確保勾選 `Create groups`
   - ✅ 確保勾選 `Add to targets: Closet`
   - 點擊 `Add`

3. **驗證檔案已加入**
   - 在專案導覽器中應該能看到新的資料夾結構
   - 點擊任一 `.swift` 檔案，應該能正常開啟

## 方法 2: 手動編輯 project.pbxproj（進階）

如果您熟悉 Xcode 專案檔案結構，可以手動編輯，但不建議初學者使用。

## 建置專案

加入檔案後，建置專案以確保沒有錯誤：

```bash
# 在專案目錄下執行
cd /Users/mars/Desktop/Swift/Closet

# 建置專案
xcodebuild -project Closet.xcodeproj -scheme Closet -configuration Debug build
```

或在 Xcode 中按 `Cmd + B`。

## 常見問題

### Q: 檔案顯示為紅色？
**A**: 表示檔案路徑錯誤。右鍵點擊檔案 → `Show in Finder`，確認檔案存在。

### Q: 建置時出現 "No such module" 錯誤？
**A**: 確保所有檔案都已加入到 target。選擇檔案 → 右側面板 → Target Membership → 勾選 `Closet`。

### Q: 舊的 ClosetView 和新的 WardrobeView 衝突？
**A**: 可以保留舊的 `ClosetView.swift` 作為參考，或者刪除它。目前 `TabbarView.swift` 已更新為使用 `WardrobeView()`。

## 執行 App

1. 在 Xcode 中選擇模擬器（例如 iPhone 15 Pro）
2. 按 `Cmd + R` 執行
3. App 應該會啟動並顯示衣櫃畫面，包含 14 件範例衣物

## 檔案清單

確保以下檔案都已加入專案：

```
✅ Theme/ColorTheme.swift
✅ Models/Category.swift
✅ Models/ClothingItem.swift
✅ ViewModels/WardrobeViewModel.swift
✅ Services/MockDataService.swift
✅ Views/Wardrobe/WardrobeView.swift
✅ Views/Wardrobe/AddEditClothingView.swift
✅ Views/Wardrobe/ClothingDetailView.swift
✅ Views/Components/ClothingItemCard.swift
✅ Views/Components/CategoryFilterView.swift
```

## 下一步

檔案加入成功後，就可以：
1. 執行 App 測試功能
2. 查看 [README.md](file:///Users/mars/Desktop/Swift/Closet/README.md) 了解專案結構
3. 開始開發下一個功能（穿搭、日曆等）
