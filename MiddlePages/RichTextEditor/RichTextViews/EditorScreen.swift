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

private extension EditorScreen {
    
    var editor: some View {
        RichTextEditor(text: $text, context: context) {
            $0.textContentInset = CGSize(width: 10, height: 20)
        }
        .background(Material.regular)
        .cornerRadius(5)
        .focusedValue(\.richTextContext, context)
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
            if element == "attentionEmotionSocial" {
                session.attentionSocialEmotionalFunctioningText = text
            } else if element == "riskSummary" {
                session.riskSummaryText = text
            } else if element == "observationImpressionComments" {
                session.observationImpressionText = text
            }
        }) {
            Text("Save")
        }
    }
}

struct EditorScreen_Previews: PreviewProvider {
    
    static var previews: some View {
        let session = SessionModel();
        EditorScreen(session: session, element: "", text: NSAttributedString.empty)
    }
}

