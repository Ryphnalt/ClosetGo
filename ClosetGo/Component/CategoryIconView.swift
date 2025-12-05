//
//  CategoryIconView.swift
//  ClosetGo
//
//  Created by Mars Lee on 2025/12/4.
//

import SwiftUI

struct CategoryIconView: View {
    let iconString: String
    let size: CGFloat
    
    init(_ iconString: String, size: CGFloat = 14) {
        self.iconString = iconString
        self.size = size
    }
    
    var body: some View {
        Group {
            // Check if the icon is an emoji (single character and not an SF Symbol)
            if iconString.count == 1 && iconString.first?.isEmoji == true {
                // Display as emoji
                Text(iconString)
                    .font(.system(size: size))
            } else {
                // Display as SF Symbol
                Image(systemName: iconString)
                    .font(.system(size: size))
            }
        }
    }
}

// Extension to check if a character is an emoji
extension Character {
    var isEmoji: Bool {
        guard let scalar = unicodeScalars.first else { return false }
        return scalar.properties.isEmoji && (scalar.value > 0x238C || unicodeScalars.count > 1)
    }
}
