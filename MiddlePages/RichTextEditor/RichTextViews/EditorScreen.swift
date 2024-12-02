//
//  EditorScreen.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 7/20/23.
//

import RichTextKit
import SwiftUI

struct EditorScreen: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @StateObject var context = RichTextContext(fontSize: 38)
    
    @State private var showingNote = false
    @State private var abbrevDetect = false
    
    var element: String

    @State var text: NSAttributedString
    
    var body: some View {
        VStack {
            toolbar
            editor
                .padding()
                .frame(minHeight: 400)
            
            saveButton
        }
        .background(Color.primary.opacity(0.15))
        .viewDebug()
        
    }
}

extension String {
    func contains(_ strings: [String: String]) -> Bool {
        strings.keys.contains { contains($0) }
    }
}

extension EditorScreen {
    
    var editor: some View {
        
        RichTextEditor(text: $text, context: context) {
            $0.textContentInset = CGSize(width: 10, height: 20)
        }
        
        .background(Material.regular)
        .cornerRadius(5)
    }

    var toolbar: some View {
        RichTextKeyboardToolbar(
            context: context,
            leadingButtons: {},
            trailingButtons: {}
        )
    }
        
    var saveButton: some View {
        Button(action: {
            if text.string.lowercased().contains(abbreviations) {
                abbrevDetect = true
                    
                // Need to figure out how to implement automatic abbreviation conversion
                
                let mutable = NSMutableAttributedString(attributedString: text)
                
//                for (abbrev, phrase) in abbreviations {
//                    text = NSAttributedString(string: text.string.replacingOccurrences(of: abbrev, with: phrase))
//                }
                                                
            } else {
                abbrevDetect = false
            }
            
            showingNote = true
            
            switch element {
            case "additionalComments":
                sessionViewModel.additionalCommentsText = text
            case "attentionEmotionSocial":
                sessionViewModel.attentionSocialEmotionalFunctioningText = text
            case "riskSummary":
                sessionViewModel.riskSummaryText = text
            case "summaryOfConclusions":
                sessionViewModel.summaryOfConclusionsText = text
            case "furtherTasksAndRecommendations":
                sessionViewModel.furtherTasksAndRecommendationsText = text
            case "technologyDetails":
                sessionViewModel.technologyDetailsText = text
            case "observationImpressionComments":
                sessionViewModel.observationImpressionText = text
            case "largeObjectManipulationComments":
                sessionViewModel.largeObjectManipulationText = text
            case "stationaryComments":
                sessionViewModel.stationaryText = text
            case "locomotionComments":
                sessionViewModel.locomotionText = text
            case "movementComments":
                sessionViewModel.movementText = text
            case "graspingComments":
                sessionViewModel.graspingText = text
            case "visualMotorIntegrationComments":
                sessionViewModel.visualMotorIntegrationText = text
            case "reflexComments":
                sessionViewModel.reflexText = text
            default:
                print("No match for textbox.")
            }
            
//            print(AttributedString(text))
        }) {
            Text("Save")
                .font(.custom("InriaSans-Regular", size: 36))
                .foregroundColor(.white)
                .frame(width: 695, height: 50)
                .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                .cornerRadius(10)
        }
        .padding(.bottom, 20)
        .alert(isPresented: $showingNote) {
            if abbrevDetect {
                Alert(title: Text("Abbreviations have been detected."), message: Text("Abbreviations are not automatically converted."), dismissButton: .default(Text("OK")))
            } else {
                Alert(title: Text("No abbreviations used."), dismissButton: .default(Text("OK")))
            }
        }
    }
}

struct EditorScreen_Previews: PreviewProvider {
    static let sessionViewModel: SessionViewModel = sessionViewModel
    static var previews: some View {
        EditorScreen(element: "", text: NSAttributedString.empty)
            .environmentObject(sessionViewModel)
    }
}


import SwiftUI


// Extension to add a new initializer
extension RichTextContext {
    convenience init(fontSize: Int) {
        
        self.init() // Call the default initializer
    
        self.fontSize = CGFloat(fontSize) // Set the custom font size

    }
}
