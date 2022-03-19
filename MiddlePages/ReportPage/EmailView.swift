//
//  EmailView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 9/16/21.
//
// code from: https://stackoverflow.com/questions/56784722/swiftui-send-email
//

import SwiftUI
import UIKit
import MessageUI

struct EmailView: UIViewControllerRepresentable {
    
    @Environment(\.presentationMode) var presentation
    @Binding var result: Result<MFMailComposeResult, Error>?
    
    var sliderValues: SliderValues
    @Binding var otherComments: String
//    @Binding var radarImage: UIImage?
//    @Binding var barImage: UIImage?
    @Binding var radarRect: CGRect
    @Binding var barRect: CGRect

    class Coordinator: NSObject, MFMailComposeViewControllerDelegate {

        @Binding var presentation: PresentationMode
        @Binding var result: Result<MFMailComposeResult, Error>?

        init(presentation: Binding<PresentationMode>,
             result: Binding<Result<MFMailComposeResult, Error>?>) {
            _presentation = presentation
            _result = result
        }

        func mailComposeController(_ controller: MFMailComposeViewController,
                                   didFinishWith result: MFMailComposeResult,
                                   error: Error?) {
            defer {
                $presentation.wrappedValue.dismiss()
            }
            guard error == nil else {
                self.result = .failure(error!)
                return
            }
            self.result = .success(result)
        }
    }

    func makeCoordinator() -> Coordinator {
        return Coordinator(presentation: presentation,
                           result: $result)
    }

    func makeUIViewController(context: UIViewControllerRepresentableContext<EmailView>) -> MFMailComposeViewController {
        let vc = MFMailComposeViewController()
        vc.mailComposeDelegate = context.coordinator
        let date = "Sep 15, 2021"
        vc.setSubject("Screening result of John Smith on " + date)
        let radarImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.radarRect)
        let barImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.barRect)
        let html = ReportHTMLGenerator.generate(sliderValues: sliderValues, otherComments: otherComments, radarImage: radarImage, barImage: barImage)
        vc.setMessageBody(html, isHTML: true)
        return vc
    }

    func updateUIViewController(_ uiViewController: MFMailComposeViewController,
                                context: UIViewControllerRepresentableContext<EmailView>) {

    }

}

//struct EmailView_Previews: PreviewProvider {
//    static var previews: some View {
//        EmailView()
//    }
//}
