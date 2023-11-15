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
    @StateObject var context = RichTextContext()
    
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
        }) {
            Text("Save")
                .font(.custom("InriaSans-Regular", size: 36))
                .foregroundColor(.white)
                .frame(width: 695, height: 50)
                .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                .cornerRadius(10)
        }
        .padding(.bottom, 20)
    }
}

struct EditorScreen_Previews: PreviewProvider {
    static let sessionViewModel: SessionViewModel = sessionViewModel
    static var previews: some View {
        EditorScreen(element: "", text: NSAttributedString.empty)
            .environmentObject(sessionViewModel)
    }
}

