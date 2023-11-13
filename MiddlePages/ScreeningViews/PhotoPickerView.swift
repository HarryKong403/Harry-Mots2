//
//  ImageView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/20/23.
//

import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
    @EnvironmentObject var photoPicker: PhotoPickerViewModel
    var body: some View {
        VStack {
            PhotosPicker(selection: $photoPicker.imageSelection, matching: .images) {
                Text("Select image")
                    .font(.custom("InriaSans-regular", size: 30))
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    PhotoPickerView()
}
