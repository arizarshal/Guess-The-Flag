//
//  ProminentTitle.swift
//  Guess the Flag
//
//  Created by ariz arshal on 30/12/25.
//
//Custom View modifier , which can be used anywhere to apply font and color


import SwiftUI

struct ProminentTitle: ViewModifier {
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.largeTitle.bold())
            .foregroundColor(color)
    }
}


//extension: Instead of the calling longer modifier syntax.
extension View {
    func prominentTitle(color: Color = .white) -> some View {
        modifier(ProminentTitle(color: color))
    }
}
