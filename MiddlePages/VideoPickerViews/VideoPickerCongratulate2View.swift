//
//  VideoPickerComeHere1View.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 2/12/24.
//

import AVKit
import SwiftUI
import PhotosUI

struct VideoPickerCongratulate2View: View {
    enum LoadState {
        case unknown, loading, loaded(Movie), failed
    }
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var loadState = LoadState.unknown
    
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    @Environment(\.managedObjectContext) var moc

    var body: some View {
        VStack {
            PhotosPicker("Select Video", selection: $selectedItem, matching: .videos)

            switch loadState {
            case .unknown:
                if let url = sessionViewModel.profile.parentGuardian2RecordingCongratulate {
                    HStack {
                        VideoPlayer(player: AVPlayer(url: url))
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                        
                        Button(role: .destructive) {
                            selectedItem = nil
                            sessionViewModel.profile.parentGuardian2RecordingCongratulate = nil
                            loadState = .failed
                        } label: {
                            Image(systemName: "xmark.circle")
                                .foregroundColor(.red)
                        }
                    }
                } else {
                    EmptyView()
                }
            case .loading:
                ProgressView()
            case .loaded(let movie):
                HStack {
                    VideoPlayer(player: AVPlayer(url: movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                    
                    Button(role: .destructive) {
                        selectedItem = nil
                        sessionViewModel.profile.parentGuardian2RecordingCongratulate = nil
                        loadState = .failed
                    } label: {
                        Image(systemName: "xmark.circle")
                            .foregroundColor(.red)
                    }
                }
            case .failed:
                EmptyView()
            }
        }
       .onChange(of: selectedItem) { _ in
           Task {
               do {
                   loadState = .loading
                   
                   if let movie = try await selectedItem?.loadTransferable(type: Movie.self) {
                       loadState = .loaded(movie)
                       sessionViewModel.profile.parentGuardian2RecordingCongratulate = movie.url
                                              
                       print(movie.url)

                       // Add movie to store on core data
                       let childProfile = Child_Profile(context: moc)
                       childProfile.parent2CongratulateUrl = movie.url
                       try? moc.save()
                   } else {
                       loadState = .failed
                   }
               } catch {
                   loadState = .failed
               }
           }
       }
    }
}

extension VideoPickerCongratulate2View {
    struct Movie: Transferable {
        let url: URL
        
        static var transferRepresentation: some TransferRepresentation {
            FileRepresentation(contentType: .movie) { movie in
                SentTransferredFile(movie.url)
            } importing: { received in
                let copy = URL.documentsDirectory.appending(path: "congratulate_2_movie.mp4")
                
                if FileManager.default.fileExists(atPath: copy.path()) {
                    try FileManager.default.removeItem(at: copy)
                }
                
                try FileManager.default.copyItem(at: received.file, to: copy)
                return Self.init(url: copy)
            }
        }
    }
}

#Preview {
    PhotoPickerView()
}
