//
//  ImagePickerViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/20/23.
//

import SwiftUI
import PhotosUI

@MainActor
final class PhotoPickerViewModel: ObservableObject {
    var sessionModel: SessionModel
    
    init(sessionModel: SessionModel) {
          self.sessionModel = sessionModel
      }
    
    @Published var imageSelection: PhotosPickerItem? = nil {
        didSet {
            setImage(from: imageSelection)
        }
    }
    private func setImage(from selection: PhotosPickerItem?) {
        guard let selection else { return }
        
        Task {
            if let data = try? await selection.loadTransferable(type: Data.self) {
                if let uiImage = UIImage(data: data) {
                    sessionModel.profile.profilePicture = uiImage
                  return
                }
            }
  
        }
    }
}

