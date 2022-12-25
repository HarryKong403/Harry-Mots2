//
//  QuestionViewApp.swift
//  QuestionView
//
//  Created by mac on 11/5/21.
//

import SwiftUI

@main
struct QuestionViewApp: App {
    var body: some Scene {
        WindowGroup {
            QuestionView(audioRecorder: AudioRecorder())
                .environmentObject(ContentModel())
        }
    }
}
