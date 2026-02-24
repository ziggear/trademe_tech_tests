//
//  AppTheme.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//
import SwiftUI

/**
 provides global theme definitions
 */
struct AppStyle {
    // color definitions from tangram
    struct Colors {
        static let tasman = Color(hex: "#148FE2")     // Tasman 500
        static let feijoa = Color(hex: "#29A754")     // Feijoa 500
        static let textDark = Color(hex: "#393531")   // Bluff Oyster 800
        static let textLight = Color(hex: "#85807B")  // Bluff Oyster 600
    }
    
    struct Fonts {
        static let title = SwiftUI.Font.system(size: 14, weight: .bold)
        static let subtitle = SwiftUI.Font.system(size: 12, weight: .medium)
    }
}

/**
 converts html hex colors into Color
 */
extension Color {
    init?(hex: String) {
        let hexString = hex.trimmingCharacters(in: .whitespacesAndNewlines)
            .hasPrefix("#") ? String(hex.dropFirst()) : hex
        guard hexString.count == 6, let hexNumber = UInt64(hexString, radix: 16) else {
            return nil
        }

        let r = Double((hexNumber & 0xFF0000) >> 16) / 255
        let g = Double((hexNumber & 0x00FF00) >> 8) / 255
        let b = Double(hexNumber & 0x0000FF) / 255

        self.init(red: r, green: g, blue: b)
    }
}
