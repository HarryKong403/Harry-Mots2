//
//  CardView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/29/22.
//

import SwiftUI

struct CardView: View {
  var page: Tutorial.Page

  var body: some View {
    VStack {
      page
        .image
        .resizable()
        .scaledToFit()
        .cornerRadius(15)
        
      VStack {
        Text(page.text)
          .font(.headline)
          .padding(.bottom, 4)
        Text(page.subtext)
          .font(.subheadline)
      }
      .frame(width: 600, height: 120)
      .multilineTextAlignment(.leading)
      .fixedSize(horizontal: false, vertical: true)
    }
  }
}

struct CardView_Previews: PreviewProvider {
    static var previews: some View {
      CardView(page: TutorialViewModel().tutorials[0].pages[0])
    }
}
