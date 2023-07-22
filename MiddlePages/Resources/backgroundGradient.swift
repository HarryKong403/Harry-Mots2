//
//  backgroundGradient.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/19/23.
//

import Foundation
import SwiftUI

extension Color {
    static let gradientBackground = LinearGradient(
       
        gradient: Gradient(colors: [Color("ui-control"), Color("ui-background")]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// for preview / use case example purposes:
struct exampleView: View{
    var body: some View {
        ZStack{
                Color.gradientBackground
                .ignoresSafeArea()
            VStack{
                Text("Hello, World")
                    .bold()
            }
        }
        // in other places you can call it like this:
        //.background(Color.gradientBackground)
        // .background(Color("gradientBackground"))
        }
    }

struct gradientBackground_Previews: PreviewProvider {
    static var previews: some View {
        exampleView()
    }
}
