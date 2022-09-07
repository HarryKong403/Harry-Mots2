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
      page.image
        .resizable()
        .scaledToFit()
      VStack {
        Text(page.text)
          .font(.headline)
          .padding(.bottom, 4)
        Text(page.subtext)
          .font(.subheadline)
      }
      .foregroundColor(.white)
      .frame(width: 600, height: 100)
      .multilineTextAlignment(.leading)
      .fixedSize(horizontal: false, vertical: true)
    }
  }
}

struct CardView_Previews: PreviewProvider {
    static var previews: some View {
      CardView(page: TutorialViewModel().tutorials[3].pages[4])
    }
}
