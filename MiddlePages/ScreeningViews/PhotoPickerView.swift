//
//  ImageView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/20/23.
//

import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
    @StateObject var session: SessionModel

    var body: some View {
        @StateObject var photoPicker = PhotoPickerViewModel(sessionModel: session)
        VStack {
            PhotosPicker(selection: $photoPicker.imageSelection, matching: .images) {
                Text("Select image")
                    .font(.custom("InriaSans-regular", size: 30))
                    .foregroundColor(.gray)
            }
        }
    }
}


struct PhotoPickerView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = SessionModel()
        sesion.loadData(bundleName: "modular")
        return PhotoPickerView(session: sesion)
    }
}

