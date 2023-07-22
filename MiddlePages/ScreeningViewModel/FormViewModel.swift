
//  ScreeningForm.swift
//  MiddlePages
//
//  Created by Manu Bhat on 1/24/23.
//

import SwiftUI

extension Form {
    func themed(_ title: String) -> some View {
        VStack {
            self.scrollContentBackground(.hidden)
        }
        .navigationTitle(title)
        .font(.inria)
        .background(Color.gradientBackground.ignoresSafeArea())
    }
}

extension Button {
    func theme() -> some View {
        self.background(Color.gradientBackground.ignoresSafeArea().padding())
       // self.background(Color.control.ignoresSafeArea().padding())
    }
}
