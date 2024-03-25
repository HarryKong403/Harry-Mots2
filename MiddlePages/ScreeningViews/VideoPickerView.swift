//
//  VideoPickerView.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 2/12/24.
//

import AVKit
import SwiftUI
import PhotosUI

struct VideoPickerView: View {
    enum LoadState {
        case unknown, loading, loaded(Movie), failed
    }
    
    let videoType: String
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var loadState = LoadState.unknown
    
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    var body: some View {
        VStack {
            PhotosPicker("Select Video", selection: $selectedItem, matching: .videos)

            switch loadState {
            case .unknown:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded(let movie):
                
                switch videoType {
                case "parent1ComeHere":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian1RecordingComeHere ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent1Stop":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian1RecordingStop ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent1TryAgain":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian1RecordingTryAgain ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent1Congratulate":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian1RecordingCongratulate ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent2ComeHere":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian2RecordingComeHere ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent2Stop":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian2RecordingStop ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent2TryAgain":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian2RecordingTryAgain ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                case "parent2Congratulate":
                    VideoPlayer(player: AVPlayer(url: sessionViewModel.profile.parentGuardian2RecordingCongratulate ?? movie.url))
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                default:
                    Text("No Available Videos")
                }
                
            case .failed:
                Text("Video import failed")
            }
        }
       .onChange(of: selectedItem) { _ in
           Task {
               do {
                   loadState = .loading
                   
                   if let movie = try await selectedItem?.loadTransferable(type: Movie.self) {
                       loadState = .loaded(movie)
                                              
                       switch videoType {
                       case "parent1ComeHere":
                           sessionViewModel.profile.parentGuardian1RecordingComeHere = movie.url
                       case "parent1Stop":
                           sessionViewModel.profile.parentGuardian1RecordingStop = movie.url
                       case "parent1TryAgain":
                           sessionViewModel.profile.parentGuardian1RecordingTryAgain = movie.url
                       case "parent1Congratulate":
                           sessionViewModel.profile.parentGuardian1RecordingCongratulate = movie.url
                       case "parent2ComeHere":
                           sessionViewModel.profile.parentGuardian2RecordingComeHere = movie.url
                       case "parent2Stop":
                           sessionViewModel.profile.parentGuardian2RecordingStop = movie.url
                       case "parent2TryAgain":
                           sessionViewModel.profile.parentGuardian2RecordingTryAgain = movie.url
                       case "parent2Congratulate":
                           sessionViewModel.profile.parentGuardian2RecordingCongratulate = movie.url
                       default:
                           // Do nothing in default case
                           print("No video available")
                       }
                       
                       // Add movie to store on core data
                       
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

struct Movie: Transferable {
    let url: URL

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(contentType: .movie) { movie in
            SentTransferredFile(movie.url)
        } importing: { received in
            let copy = URL.documentsDirectory.appending(path: "movie.mp4")

            if FileManager.default.fileExists(atPath: copy.path()) {
                try FileManager.default.removeItem(at: copy)
            }

            try FileManager.default.copyItem(at: received.file, to: copy)
            return Self.init(url: copy)
        }
    }
}

#Preview {
    PhotoPickerView()
}
