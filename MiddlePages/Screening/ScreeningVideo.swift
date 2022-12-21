//
//  ScreeningVideoRecorder.swift
//  MiddlePages
//
//  Created by Manu Bhat on 12/7/22.
//

import Foundation
import AVFoundation
import UIKit
import Photos
import SwiftUI

struct ScreeningVideoRecorder: UIViewControllerRepresentable {

    @Binding var recording: Bool;
    @Binding var movieDump: NSURL?;
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.mediaTypes = [UTType.movie.identifier]
        picker.delegate = context.coordinator
        return picker;
    }
    
    func updateUIViewController(_ camera: UIImagePickerController, context: Context) {
        
    }   
    
    func makeCoordinator() -> CameraCoordinator {
        return CameraCoordinator(picker: self)
    }
}

struct ScreeningPhotoRecorder: UIViewControllerRepresentable {

    @Binding var takingPhoto: Bool;
    @Binding var dump: UIImage?;
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.mediaTypes = [UTType.image.identifier]
        picker.delegate = context.coordinator
        return picker;
    }
    
    func updateUIViewController(_ camera: UIImagePickerController, context: Context) {
        
    }
    
    func makeCoordinator() -> CameraCoordinator {
        return CameraCoordinator(photoPicker: self)
    }
}


class CameraCoordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
    var picker: ScreeningVideoRecorder!
    var photoPicker: ScreeningPhotoRecorder!
    
    init(picker: ScreeningVideoRecorder) {
        self.picker = picker
    }
    
    init(photoPicker: ScreeningPhotoRecorder) {
        self.photoPicker = photoPicker;
    }
   
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let movie = info[.mediaURL] as? NSURL {
            self.picker.movieDump = movie
            self.picker.recording = false;
        } else if let image = info[.originalImage] as? UIImage {
            self.photoPicker.takingPhoto = false;
            self.photoPicker.dump = image
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        self.picker?.recording = false;
        self.photoPicker?.takingPhoto = false;
    }
}
