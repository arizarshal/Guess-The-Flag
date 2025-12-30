//
//  FlagImage.swift
//  Guess the Flag
//
//  Created by ariz arshal on 30/12/25.
//

import SwiftUI

struct FlagImage: View {
    let imageName: String
    
    var body: some View {
        Image(imageName)
            .clipShape(.capsule)
            .shadow(radius: 5)
            .accessibilityLabel(Text("Flag of \(imageName)"))

    }
}


#Preview {
    FlagImage(imageName: "Estonia")
}
    
