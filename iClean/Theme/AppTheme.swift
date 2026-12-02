//
//  AppTheme.swift
//  iClean
//
//  App-wide retro styling shared by every screen: the color palette and
//  the sticker-look retroPanel/retroCircle view modifiers.
//

import SwiftUI

/// Shared colors for the app's retro pink aesthetic.
enum AppTheme {
    static let babyPink = Color(red: 1.0, green: 0.85, blue: 0.89)
    static let pickerPink = Color(red: 1.0, green: 0.93, blue: 0.95)
    static let gridLinePink = Color(red: 0.94, green: 0.6, blue: 0.7)
    static let cream = Color(red: 1.0, green: 0.97, blue: 0.9)
    static let ink = Color(red: 0.13, green: 0.12, blue: 0.14)
    static let teal = Color(red: 0.36, green: 0.84, blue: 0.78)
    static let coral = Color(red: 1.0, green: 0.47, blue: 0.44)

    // Purple and Lime Color Scheme
    static let indigoPurple = Color(red: 112 / 255, green: 92 / 255, blue: 142 / 255)
    static let plumPurple = Color(red: 136 / 255, green: 102 / 255, blue: 255 / 255)
    static let lavenderPurple = Color(red: 246 / 255, green: 215 / 255, blue: 255 / 255)
    
    static let limeGreen = Color(red: 219 / 255, green: 255 / 255, blue: 170 / 255)
    static let oliveGreen = Color(red: 83 / 255.0, green: 161 / 255.0, blue: 68 / 255.0)
    static let forestGreen = Color(red: 55 / 255.0, green: 65 / 255.0,blue: 38 / 255.0)
    
    static let tangerineOrange = Color(red: 246 / 255, green: 243 / 255, blue: 142 / 255)
    static let lightYellow = Color(red: 255 / 255, green: 165 / 255, blue: 0 / 255)
    static let redOrange = Color(red: 242 / 255, green: 79 / 255, blue: 19 / 255)
}

/// Retro "sticker" treatments: a bold ink outline with a hard offset shadow.
extension View {
    /// Adds a rounded filled panel, ink outline, and fixed offset shadow behind the view.
    func retroPanel(fill: Color = AppTheme.tangerineOrange, cornerRadius: CGFloat = 14) -> some View {
        background(
            ZStack {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(AppTheme.ink)
                    .offset(x: 3, y: 4)
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(fill)
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(AppTheme.ink, lineWidth: 2)
            }
        )
    }

    /// Adds the circular version of the sticker treatment, sized by the view's bounds.
    func retroCircle(fill: Color) -> some View {
        background(
            ZStack {
                Circle()
                    .fill(AppTheme.ink)
                    .offset(x: 2.5, y: 3.5)
                Circle()
                    .fill(fill)
                Circle()
                    .stroke(AppTheme.ink, lineWidth: 2)
            }
        )
    }
}
