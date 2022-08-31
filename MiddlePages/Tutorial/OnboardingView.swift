//
//  OnboardingView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/28/22.
//

import SwiftUI

struct OnboardingView: View {

  @Environment(\.presentationMode) var presentationMode

  fileprivate var onSkip: () -> Void = {}

  var body: some View {
    VStack {
      TabView {
        ForEach(TutorialViewModel().tutorials[0].pages) { page in
          VStack {
            CardView(page: page)
              .tag(page)
            Spacer().frame(height: 50)
          }
        }
      }
      .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
      .background(Image("bg1")
        .resizable()
        .aspectRatio(contentMode: .fill))

      Button(action: onSkip) {
        Text("Skip")
          .frame(maxWidth: .infinity, maxHeight: 44)
          .background(Color.yellow)
          .font(.title2)
          .foregroundColor(.black)
          .cornerRadius(16)
          .padding(.horizontal, 90)
      }
      Spacer().frame(height: 20)
    }
  }

  public func onSkip(action: @escaping () -> Void) -> Self {
    var tutorialOnboardingView = self
    tutorialOnboardingView.onSkip = action
    return tutorialOnboardingView
  }
}

struct OnboardingView_Previews: PreviewProvider {
  static var previews: some View {
    OnboardingView()
  }
}
