//
//  ImagePickerView.swift
//  QuestionView
//
//  Created by Saja Alayadi on 12/01/2022.
//

import Foundation
import UIKit
import SwiftUI
import MobileCoreServices

struct ImagePickerView: UIViewControllerRepresentable {
    
    @Binding var selectedImage: UIImage?
    @Environment(\.presentationMode) var isPresented
    var sourceType: UIImagePickerController.SourceType
        
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = self.sourceType
        //Allow user to select both image and video as source
        imagePicker.mediaTypes = [kUTTypeImage as String, kUTTypeMovie as String]
        // User can optionally crop only a certain part of the image or video with iOS default tools
        imagePicker.allowsEditing = true
            
        imagePicker.delegate = context.coordinator // confirming the delegate
        
       
            
        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {

    }

    // Connecting the Coordinator class with this struct
    func makeCoordinator() -> Coordinator {
        return Coordinator(picker: self)
    }
}

class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
    var picker: ImagePickerView
    
    init(picker: ImagePickerView) {
        self.picker = picker
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let selectedImage = info[.originalImage] as? UIImage else { return }
        self.picker.selectedImage = selectedImage
        self.picker.isPresented.wrappedValue.dismiss()
    }
    
}
