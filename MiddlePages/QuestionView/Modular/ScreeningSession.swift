//
//  ScreeningViewModel.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import Foundation

struct ScreeningQuestionReport {
    var correct: Bool
    var notes: String?
    var audioRecording: Data?
    var imageSelectionTargets: [CGPoint]
}
struct ScreeningQuestionDescriptor: Codable {
    
}

struct ScreeningModel: Codable {
    var questions: [ScreeningQuestionDescriptor];
}

struct ScreeningReport {
    var questionResults: [ScreeningQuestionReport]
}

class ScreeningSession: ObservableObject {
    let questionsContent: [ScreeningQuestionDescriptor]
    @Published var report: [ScreeningQuestionReport]
    @Published var questionIndex = 0;
    var finished: Bool {
        return true;
    }
    
    init!(json: String) {
        let encoder = JSONDecoder()
        guard   let data = json.data(using: .utf8),
                let model = try? encoder.decode(ScreeningModel.self, from: data) else {
            return nil;
        }
        
        self.content = model
    }
    
    //file constructor
    //generally for debugging
    init!(bundleName: String) {
        let encoder = JSONDecoder()
        guard   let file = Bundle.main.url(forResource: bundleName, withExtension: "json"),
                let data = try? Data(contentsOf: file),
                let model = try? encoder.decode(ScreeningModel.self, from: data) else {
            return nil;
        }
        
        self.content = model
    }
}
