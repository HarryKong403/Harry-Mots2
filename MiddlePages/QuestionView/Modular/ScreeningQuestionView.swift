//
//  ScreeningQuestionView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI

struct ScreeningQuestionView: View {
    let question: ScreeningQuestionDescriptor
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

struct ScreeningQuestionView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningQuestionView(question: .constant(ScreeningQuestion()))
    }
}
