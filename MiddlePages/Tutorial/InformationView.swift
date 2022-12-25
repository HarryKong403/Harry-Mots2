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

  var body: some View {
      ZStack {
          TutorialMenuView()
          
          Button {
              aboutPresented = true;
          } label: {
              HStack(spacing: 5) {
                  Spacer()
                  Text("About Us")
                  Image(systemName: "person.fill.questionmark")
              }
          }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .sheet(isPresented: $aboutPresented, content: AboutNeuroLeapView.init)
    }
  }
}

struct InformationTabView_Previews: PreviewProvider {
  static var previews: some View {
    InformationView(showInfo: .constant(true))
  }
}
