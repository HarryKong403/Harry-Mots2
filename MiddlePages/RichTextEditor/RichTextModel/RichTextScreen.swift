//
//  RichTextScreen.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 7/20/23.
//

import Foundation
import SwiftUI

enum RichTextScreen: String, Equatable, Identifiable {

    case editor
}

extension RichTextScreen {

    var id: String { rawValue }

    var icon: Image {
        switch self {
        case .editor: return .textEditor
        }
    }

    var label: some View {
        Label {
            Text(title)
        } icon: {
            icon
        }
    }

    var title: String {
        switch self {
        case .editor: return "Editor"
        }
    }

    var url: URL {
        guard let url = URL(string: rawValue) else {
            fatalError("Invalid URL")
        }
        return url
    }

    @ViewBuilder
    var view: some View {
        switch self {
        case .editor:
            EditorScreen()
        }
    }
}
