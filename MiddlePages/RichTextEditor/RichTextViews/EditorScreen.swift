//
//  EditorScreen.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 7/20/23.
//

import RichTextKit
import SwiftUI

struct EditorScreen: View {
    @StateObject var session: SessionModel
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
            if element == "additionalComments" {
                session.additionalCommentsText = text
            } else if element == "attentionEmotionSocial" {
                session.attentionSocialEmotionalFunctioningText = text
            } else if element == "riskSummary" {
                session.riskSummaryText = text
            } else if element == "summaryOfConclusions" {
                session.summaryOfConclusionsText = text
            } else if element == "furtherTasksAndRecommendations" {
                session.furtherTasksAndRecommendationsText = text
            } else if element == "technologyDetails" {
                session.technologyDetailsText = text
            } else if element == "observationImpressionComments" {
                session.observationImpressionText = text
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
    
    static var previews: some View {
        let session = SessionModel();
        EditorScreen(session: session, element: "", text: NSAttributedString.empty)
    }
}

