//
//  ImagePickerView.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 7/20/23.
//

import PhotosUI
import SwiftUI

@available(iOS 16.0, *)
struct ImagePickerView: View {
    @State private var selectedItems = [PhotosPickerItem]()
    @State private var selectedImages = [Image]()
    
    @State private var showingImageDetail = false
    
    var body: some View {
        
        Button(action: {

        }) {
            PhotosPicker("Select Images (\(selectedItems.count) Items)", selection: $selectedItems, matching: .images)
                .padding()
                .font(.inriaSmall)
                .foregroundColor(.white)
//                .bold()
                .background(Color.accentColor)
                .cornerRadius(10)
        }

           // Display images that are selected
//           ScrollView {
//              // LazyVStack {
//                   ForEach(0..<selectedImages.count, id: \.self) { i in
//                       VStack{
//                           selectedImages[i]
//                               .resizable()
//                               .scaledToFit()
//                               .frame(width: 300, height: 300)
//                       }
//                   }
//               //}
//           }
//           .onChange(of: selectedItems) { _ in
//               Task {
//                   selectedImages.removeAll()
//                   for item in selectedItems {
//                       if let data = try? await item.loadTransferable(type: Data.self) {
//                           if let uiImage = UIImage(data: data) {
//                               let image = Image(uiImage: uiImage)
//                               selectedImages.append(image)
//                           }
//                       }
//                   }
//               }
//           }
        
    }
}
@available(iOS 16.0, *)
struct ImagePickerView_Previews: PreviewProvider {
    static var previews: some View {
        ImagePickerView()
    }
}
