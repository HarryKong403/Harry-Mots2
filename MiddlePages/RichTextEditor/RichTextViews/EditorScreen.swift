//
//  EditorScreen.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 7/20/23.
//

import RichTextKit
import SwiftUI

struct EditorScreen: View {

    init() {
         RichTextEditor.standardRichTextFontSize = 20
    }

    @State private var text = NSAttributedString.empty
    
    @StateObject var context = RichTextContext()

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
            print(text.string)
        }) {
            Text("Save")
        }
    }
}

struct EditorScreen_Previews: PreviewProvider {
    
    static var previews: some View {
        EditorScreen()
    }
}

