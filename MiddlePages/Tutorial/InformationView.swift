//
//  InformationTabView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 9/3/22.
//

import SwiftUI

struct InformationView: View {
  @Binding var showInfo: Bool
  @State private var aboutPresented = false

  init(showInfo: Binding<Bool>) {
    self._showInfo = showInfo
  }

  var body: some View {
    ZStack {
      TutorialMenuView()
      VStack {
        Spacer()

        HStack {
          Spacer()

          VStack (alignment: .center) {
            Group {
              Button {
                aboutPresented.toggle()
              } label: {
                Image(systemName: "person.fill.questionmark")
                  .font(.system(.largeTitle))
                  .frame(width: 77, height: 70)
                  .foregroundColor(Color.white)
                  .padding(.bottom, 7)
              }
              .sheet(isPresented: $aboutPresented, content: AboutNeuroLeapView.init)
              .background(Color.orange)
              .cornerRadius(38.5)
              .shadow(color: Color.black.opacity(0.3),
                      radius: 3,
                      x: 3,
                      y: 3)

              Text("About Us")
                .font(.title3)
                .shadow(color: Color.black.opacity(0.3), radius: 3, x: 3, y: 3)
                .padding(.bottom, 24)
            }
            .padding(.trailing, 36)
          }
        }
      }
    }
  }
}

struct InformationTabView_Previews: PreviewProvider {
  static var previews: some View {
    InformationView(showInfo: .constant(true))
  }
}
