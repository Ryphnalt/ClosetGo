# Closet iOS App - 開發文件

## 專案概述
Closet 是一個衣櫃管理 iOS App，使用 Swift 和 SwiftUI 開發。

### 主色系
- **主色**: #8B7AB8 (優雅紫色)
- **輔助色**: #A594C8 (淺紫色)
- **強調色**: #6B5B95 (深紫色)
- **背景色**: #F8F7FA (淺灰紫)

## 專案結構

```
Closet/
├── ClosetApp.swift              # App 入口
├── TabbarView.swift             # 主要 Tab Bar
├── Theme/
│   └── ColorTheme.swift         # 顏色主題定義
├── Models/
│   ├── ClothingItem.swift       # 衣物資料模型
│   └── Category.swift           # 分類資料模型
├── ViewModels/
│   └── WardrobeViewModel.swift  # 衣櫃功能 ViewModel
├── Services/
│   └── MockDataService.swift    # 假資料服務
└── Views/
    ├── Wardrobe/
    │   ├── WardrobeView.swift          # 衣櫃主畫面
    │   ├── AddEditClothingView.swift   # 新增/編輯衣物
    │   └── ClothingDetailView.swift    # 衣物詳細資訊
    └── Components/
        ├── ClothingItemCard.swift      # 衣物卡片元件
        └── CategoryFilterView.swift    # 分類篩選元件
```

## 已完成功能

### Phase 1: 衣櫃功能 ✅

#### 1. 資料模型
- **ClothingItem**: 衣物資料，包含名稱、分類、顏色、季節、品牌、尺寸、備註等
- **Category**: 分類資料，支援預設分類和自訂分類
- **Season**: 季節枚舉（春夏秋冬、四季）

#### 2. 主要畫面
- **WardrobeView**: 衣櫃主畫面
  - 搜尋功能
  - 分類篩選（橫向滾動）
  - 網格式衣物展示
  - 浮動新增按鈕
  - 顯示衣物數量

#### 3. 新增/編輯衣物
- **AddEditClothingView**: 新增或編輯衣物
  - 照片上傳（模擬）
  - 基本資訊：名稱、分類、品牌、尺寸
  - 詳細資訊：顏色選擇器、季節選擇
  - 備註欄位

#### 4. 衣物詳細資訊
- **ClothingDetailView**: 顯示衣物完整資訊
  - 大圖展示
  - 收藏功能
  - 完整資訊顯示
  - 編輯/刪除操作

#### 5. UI 元件
- **ClothingItemCard**: 衣物卡片
  - 顏色標示
  - 收藏按鈕
  - 分類圖示
  - 季節標籤

- **CategoryFilterView**: 分類篩選
  - 橫向滾動
  - 選中狀態
  - 新增分類按鈕

## 假資料

MockDataService 提供了 14 件範例衣物，涵蓋所有分類：
- 上衣：4 件
- 褲子：3 件
- 裙子：2 件
- 鞋子：3 件
- 配件：2 件

## 使用方式

### 1. 將新檔案加入 Xcode 專案

在 Xcode 中：
1. 右鍵點擊 `Closet` 資料夾
2. 選擇 "Add Files to Closet..."
3. 選擇以下資料夾：
   - Theme/
   - Models/
   - ViewModels/
   - Services/
   - Views/Wardrobe/
   - Views/Components/

### 2. 建置專案

```bash
# 在 Xcode 中按 Cmd+B 建置
# 或使用命令列
xcodebuild -project Closet.xcodeproj -scheme Closet build
```

### 3. 執行 App

在 Xcode 中選擇模擬器或實體裝置，按 Cmd+R 執行。

## 主要功能操作

### 瀏覽衣物
1. 開啟 App，預設顯示「衣櫃」頁面
2. 可以看到所有衣物的網格展示
3. 點擊分類標籤篩選不同類別
4. 使用搜尋框搜尋衣物

### 新增衣物
1. 點擊右下角「新增衣物」按鈕
2. 填寫衣物資訊
3. 選擇分類、顏色、季節
4. 點擊「儲存」

### 查看詳細資訊
1. 點擊任一衣物卡片
2. 查看完整資訊
3. 可以編輯或刪除

### 收藏衣物
1. 在卡片或詳細頁面點擊愛心圖示
2. 收藏的衣物會標記紅色愛心

### 新增自訂分類
1. 在分類篩選列點擊「新增」按鈕
2. 輸入分類名稱
3. 新分類會出現在篩選列中

## 待開發功能

### Phase 2: 穿搭功能
- 穿搭組合建立
- 衣物搭配預覽
- 穿搭收藏

### Phase 3: 日曆功能
- 每日穿搭記錄
- 月曆檢視
- 穿搭統計

### Phase 4: 個人設定
- 使用者登入
- 資料同步
- 系統設定

## 技術細節

### 架構模式
- **MVVM**: Model-View-ViewModel
- **SwiftUI**: 宣告式 UI 框架
- **Combine**: 響應式程式設計（透過 @Published）

### 資料管理
- 目前使用記憶體儲存（@StateObject, @ObservedObject）
- 未來可整合 Core Data 或 Firebase

### 顏色系統
- 使用 Hex 顏色碼
- 支援深色模式
- 統一的 ColorTheme 管理

## 注意事項

1. **照片上傳**: 目前是模擬功能，實際照片選擇器需要整合 PHPickerViewController
2. **資料持久化**: 目前資料僅存在記憶體中，關閉 App 後會消失
3. **Parchment 套件**: 舊的 ClosetView 使用了 Parchment 套件，新版本不需要

## 下一步建議

1. 測試所有功能是否正常運作
2. 整合真實的照片選擇器
3. 加入資料持久化（UserDefaults 或 Core Data）
4. 開始開發穿搭功能
