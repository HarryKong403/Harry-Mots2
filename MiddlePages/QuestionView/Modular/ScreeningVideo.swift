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

class CameraCoordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
    var picker: ScreeningVideoRecorder
    
    init(picker: ScreeningVideoRecorder) {
        self.picker = picker
    }
   
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let movie = info[.mediaURL] as? NSURL else {
            return
        }
        
        self.picker.movieDump = movie
        self.picker.recording = false;
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        self.picker.recording = false;
    }
}
