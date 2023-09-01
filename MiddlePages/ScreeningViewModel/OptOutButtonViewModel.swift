//
//  OptOutViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 7/20/23.
//

import SwiftUI

struct OptOutButtonViewModel: View {
    @Binding var isChecked: Bool
    var body: some View {
       
            CheckBoxViewModel(isChecked: $isChecked)
            Text("Opt-out")
                .font(.custom("InriaSans-Regular", size: 26))
    }
}


