//
//  Color+Hex.swift
//  LifeQuest
//
//  Created by Icy on 12/15/26.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        let value = UInt64(hex, radix: 16) ?? 0

        self.init(
            .sRGB,
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255,
            opacity: 1
        )
    }

    static let grayBG = Color(hex: "#F2F4F7")
    static let greenHP = Color(hex: "#57A711")
    static let redS = Color(hex: "#E4113F")
    static let yellowF = Color(hex: "#FFB703")
    static let blueI = Color(hex: "#2892D7")
    static let purpleC = Color(hex: "#8E3894")
    static let blueButton = Color(hex: "#23346C")
    static let goldOutline = Color(hex: "BC7410")
}
