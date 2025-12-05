//
//  TabbarView.swift
//  Closet
//
//  Created by Mars Lee on 2024/6/17.
//

import SwiftUI

struct TabbarView: View {
    var body: some View {
        TabView {
            WardrobeView()
                .tabItem {
                    Image("TabbarCloset")
                    Text("衣櫃")
                }
            
            OutfitView()
                .tabItem {
                    Image("TabbarOutfit")
                    Text("穿搭")
                }
            
            CalendarView()
                .tabItem {
                    Image("TabbarCalendar")
                    Text("日曆")
                }
            
            SettingsView()
                .tabItem {
                    Image("TabbarSetting")
                    Text("設定")
                }
        }
    }
}

struct TabbarView_Previews: PreviewProvider {
    static var previews: some View {
        TabbarView()
    }
}
