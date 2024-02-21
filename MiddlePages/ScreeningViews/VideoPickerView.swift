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
    
    @State private var selectedItems = [PhotosPickerItem]()
    @State private var loadState = LoadState.unknown
    
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    var body: some View {
        VStack {
            PhotosPicker("\(selectedItems.count)/4 Videos Selected", selection: $selectedItems, maxSelectionCount: 4, matching: .videos)

            switch loadState {
            case .unknown:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded(let movie):
                VideoPlayer(player: AVPlayer(url: movie.url))
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            case .failed:
                Text("Video import failed")
            }
        }
       .onChange(of: selectedItems) { _ in
           Task {
               for item in selectedItems {
                   do {
                       loadState = .loading
                       
                       if let movie = try await item.loadTransferable(type: Movie.self) {
                           loadState = .loaded(movie)
                           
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
