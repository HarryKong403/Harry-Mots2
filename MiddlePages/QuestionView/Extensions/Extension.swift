//
//  Extension.swift
//  QuestionView
//
//  Created by mac on 11/6/21.
//

import SwiftUI

extension Color {
    
    static func rgb(r: Double, g: Double, b: Double) -> Color {
        return Color(red: r / 255 , green: g / 255, blue: b / 255)
    }
    
    static let backgroundColor = Color.rgb(r: 21, g: 21, b: 21)
    static let outlineColor = Color.rgb(r: 54, g: 255, b: 203)
    static let trackColor = Color.rgb(r: 45, g: 56, b: 95)
    static let pulsatingColor = Color.rgb(r: 73, g: 113, b: 148)
    
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }
}

extension Date
{
    func toString( dateFormat format  : String ) -> String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: self)
    }

}

//@available(iOS 15.0, *)
struct ImageOrVideoView: View {
    //@Environment(\.dismiss) var dismiss
    private var attachedImage: UIImage
    var body: some View {
        HStack{
        Image(uiImage: attachedImage)
            .resizable()
            .frame(width: 500, height: 500, alignment: .center)
            .aspectRatio(contentMode: .fit)
        }
    }
}

// custom view for the images used as label for the buttons on questionView
struct qvButtonLabelImageView :View {
    var imageName : String
    
    var body: some View{
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 80, height: 80)
    }
}


