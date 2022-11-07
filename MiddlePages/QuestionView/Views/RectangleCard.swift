//
//  RectangleCard.swift
//  QuestionView
//
//  Created by mac on 11/14/21.
//

import SwiftUI

// from previous version
struct RectangleCard: View {
    var color = Color.white
    var body: some View {
       
     Rectangle()
            .foregroundColor(color)
            .cornerRadius(10)
            .shadow(radius: 5)
        // this is a more dynamic way of adding width and height to rectangle
//            .aspectRatio(CGSize(width: 335, height: 275), contentMode: .fit)
    }
}

struct RectangleCard_Previews: PreviewProvider {
    static var previews: some View {
        RectangleCard()
    }
}

