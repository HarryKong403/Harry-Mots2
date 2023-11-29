//
//  ImageView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/20/23.
//

import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
//    @EnvironmentObject var photoPicker: PhotosPickerItem?
//    @State private var selectedImage: Image?
//
//    var body: some View {
//        VStack {
//            PhotosPicker(selection: $photoPicker.imageSelection, matching: .images) {
//                Text("Select image")
//                    .font(.custom("InriaSans-regular", size: 30))
//                    .foregroundColor(.gray)
//            }
//            .environmentObject(SessionViewModel)
//        }
//    }
    
    @State private var avatarItem: PhotosPickerItem?
    @State private var avatarImage: Image?
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    var body: some View {
        VStack {
            PhotosPicker("Select Image", selection: $avatarItem, matching: .images)

            if let avatarImage {
                avatarImage
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
            }
        }
            .onChange(of: avatarItem) { _ in
                Task {
                    if let data = try? await avatarItem?.loadTransferable(type: Data.self) {
                        if let uiImage = UIImage(data: data) {
                            avatarImage = Image(uiImage: uiImage)
                            sessionViewModel.profile.profilePicture = uiImage
                            return
                        }
                    }
                }
            }
        }
    
    
}

#Preview {
    PhotoPickerView()
}
