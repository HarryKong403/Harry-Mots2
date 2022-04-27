//
//  SubmitReportPopupView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 10/18/21.
//

import SwiftUI

struct SubmitReportPopupView: View {
    @Binding var showPopUp: Bool
    var submission = ReportSubmission(submissionStatus: true)
    
    var body: some View {
        ZStack {
            if showPopUp {
                Color.black.opacity(0.3).edgesIgnoringSafeArea(.all)
                VStack() {
                    Text("Status: " + submission.submissionText)
                        .font(.title)
                        .padding()
                        .multilineTextAlignment(.center)
                    Text("The report was submitted successfully on 10/18/2021.")
                        .font(.title2)
                        .padding()
                    Text("The report ID is: \(submission.id)")
                        .font(.title2)
                        .padding()
                    done
                }
                .padding()
                .frame(width: 730, height: 500)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 20)
            }
        }
    }
    
    private var done : some View {
        Button {
            withAnimation {
                self.showPopUp = false
             }
        } label: {
            Text("Done")
        }
    }
}

struct ReportSubmission: Identifiable {
    let id = UUID()
    var submissionStatus: Bool
    var submissionText: String {
        if submissionStatus {
            return "Success"
        } else {
            return "Failed"
        }
    }
}

//struct SubmitReportPopupView_Previews: PreviewProvider {
//    static var previews: some View {
//        SubmitReportPopupView()
//    }
//}
