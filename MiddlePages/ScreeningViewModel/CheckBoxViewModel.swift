//
//  SwiftUIViewAutoPopulationCheckBoxView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 5/17/23.
//

import SwiftUI

struct CheckBoxViewModel: View {
        @Binding var isChecked: Bool

        var body: some View {
            Image(systemName: isChecked ? "checkmark.square.fill" : "square")
                .resizable()
                .scaledToFit()
                .foregroundColor(.gray)
                .background(.white)
                .frame(width: 22, height: 22, alignment: .leading)
                .onTapGesture {
                    self.isChecked.toggle()
                }
        }
    }


struct CheckBoxViewModel_Previews: PreviewProvider {
    struct temp: View {
        @State var checked: Bool = true
        var body: some View {
            CheckBoxViewModel(isChecked: $checked)
        }
    }
    static var previews: some View {
        temp()
    }
}
