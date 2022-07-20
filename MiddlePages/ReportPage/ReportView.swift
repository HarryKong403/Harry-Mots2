//
//  ReportView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 8/18/21.
//

import SwiftUI
import MessageUI

struct ReportView: View {
    // Integration with RecentScreeningView
    @Environment(\.rootPresentationMode) private var rootPresentationMode: Binding<RootPresentationMode>
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @State var result: Result<MFMailComposeResult, Error>? = nil
    @State var isShowingMailView = false
    
    @State private var radarRect: CGRect = .zero
    @State private var barRect: CGRect = .zero
    @State private var radarImage: UIImage? = nil
    @State private var barImage: UIImage? = nil
    
    @State private var otherCommentsText = ""
    
    private let assessmentInfoFields = ["Screening Date", "Screening Time", "Child's First Name", "Child's Middle Name", "Child's Last Name", "Date of Birth", "Age", "Specialist's First Name", "Specialist's Last Name", "Primary Physician/Teacher's First Name", "Primary Physician/Teacher's Last Name", "Screening City", "Screening Zip Code", "Grade", "Vision Test", "Hearing Test"]
    
    private let overviewFields = ["Total Score", "Total Percentage", "Question(s) Not Answered"]
    
    private let chartLabels = ["Attention to People", "Attention to Environment", "Auditory Reception", "Play", "Semantics"]
    
    //show the change Rating view before the Report is shown
    @State private var showPopUp = true;
    
    @State var showMainView = true;
    @State private var showReportSubView = false;
    
    private var data = [1.0, 2.0, 3.0, 4.0, 5.0]
    
    @ObservedObject private var sliderValues = SliderValues()
    
    var body: some View {
        // Idea: create another view with just charts. only show if showChartView is true. Toggle var when
        // email button clicked. Take image once it is visible. Immediately toggle back showChartView.
        ZStack {
            ScrollView {
                LazyVStack(alignment: .leading) {
                    reportTitle
                    basicInfo
                    changeRating
                    CommentsEntry(comments: $otherCommentsText)
                    overview
                    radarChart
                    barChart
                    detail
                    disclaimer
                    submitReportButton
                }
                .navigationTitle("Report")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarBackButtonHidden(true)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            // Came directly from RecentScreeningView
                            if self.rootPresentationMode.wrappedValue == false {
                                // Make RecentScreeningsView update to reflect any changes to the profile page by changing recentScreenings
//                                recentScreenings.validateChildScreenings()
//                                recentScreenings.curProfile = profileData
                                self.presentationMode.wrappedValue.dismiss()
                            } else {
                                // Came from SelectCategoriesView
                                self.rootPresentationMode.wrappedValue.dismiss()
                            }
                        } label : {
                            Text("Back")
                        }
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        submitReport
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        gmail
                    }
                }
            }.opacity(showMainView ? 1 : 0)
            VStack {
                backgroundRadarChart
                backgroundBarChart
            }
            .opacity(showMainView ? 0 : 1)
            ChangeRatingPopupView(showPopUp: $showPopUp, sliderVals: sliderValues)
            SubmitReportPopupView(showPopUp: $showReportSubView)
        }
    }
    
    var reportTitle: some View {
        Text("Screening Report")
            .font(.largeTitle)
            .padding()
    }
    
    var basicInfo: some View {
        VStack(alignment: .leading) {
            Text("Basic Information")
                .font(.title)
                .foregroundColor(Color.gray)
                .padding()
            ForEach(assessmentInfoFields, id:\.self) { item in
                VStack {
                    HStack {
                        Text(item)
                        Spacer()
                        Text("Placeholder")
                    }
                    .padding(.horizontal, 30)
                    Divider()
                }
            }
            Text(sliderValues.resultText)
                .fixedSize(horizontal: false, vertical: true)
                .padding()
        }
    }
    
    //var otherComments = CommentsEntry(comments: $otherCommentsText)
    
    var back: some View {
        Button {
            self.rootPresentationMode.wrappedValue.dismiss()
        } label: {
            Text("Back")
        }
    }
    
    var submitReport: some View {
        Button {
            showReportSubView.toggle()
            print("submit report")
        } label: {
            Text("Submit Report")
        }
    }
    
    var gmail: some View {
        Button {
            print("Gmail")
            self.showMainView = false;
            print(self.radarRect)
//            radarImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.radarRect)
//            barImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.barRect)
            //self.showMainView.toggle()
            isShowingMailView.toggle()
        } label: {
            Image(systemName: "envelope")
        }
        .disabled(!MFMailComposeViewController.canSendMail())
        .sheet(isPresented: $isShowingMailView, onDismiss: didDismiss) {
            EmailView(result: self.$result, sliderValues: sliderValues, otherComments: $otherCommentsText, radarRect: self.$radarRect, barRect: self.$barRect)
        }
    }
    
    func didDismiss() {
        showMainView = true
    }
    
    var resultSummary: some View {
        Text(sliderValues.resultText)
            .fixedSize(horizontal: false, vertical: true)
            .padding()
    }
    
    var changeRating: some View {
        HStack {
            Spacer()
            Button {
                print("change rating")
                withAnimation(.linear(duration: 1)) {
                    showPopUp.toggle()
                }
            } label: {
                Text("Change Rating")
                    .padding()
                    .foregroundColor(Color.white)
                    .background(RoundedRectangle(cornerRadius: 25).fill(Color.orange))
            }
            .cornerRadius(25)
            Spacer()
        }
    }
    
    var overview: some View {
        VStack(alignment: .leading) {
            Text("Overview")
                .font(.title2)
                .foregroundColor(.gray)
                .padding()
            ForEach(overviewFields, id:\.self) { item in
                VStack {
                    HStack {
                        Text(item)
                        Spacer()
                        Text("Placeholder")
                    }
                    .padding(.horizontal)
                    Divider()
                }
            }
        }
        .padding(.vertical)
    }
    
    var backgroundRadarChart: some View {
        VStack(alignment: .leading) {
            HStack {
                Spacer()
                RadarChartView(data: data, labels: chartLabels, width: 400, gridColor: Color.gray, dataColor: Color.blue)
                    .frame(width: 400, height: 400, alignment: .center)
                Spacer()
            }
        }
        .padding()
        .background(RectGetter(rect: $radarRect))
    }
    
    var radarChart: some View {
        VStack(alignment: .leading) {
            HStack {
                Spacer()
                RadarChartView(data: data, labels: chartLabels, width: 500, gridColor: Color.gray, dataColor: Color.blue)
                    .frame(width: 500, height: 500, alignment: .center)
                Spacer()
            }
        }
        .padding()
        .padding(.top, 80)
        //.background(RectGetter(rect: $radarRect))
        .onTapGesture {
            print(self.radarRect)
            //self.radarImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.radarRect)
        }
    }
    
    var backgroundBarChart: some View {
        VStack(alignment: .leading) {
            HStack {
                Spacer()
                BarChartView(data: data, labels: chartLabels, accentColor: Color.orange, axisColor: Color.gray, showGrid: true, gridColor: Color.gray, spacing: 10)
                    .frame(width: 600, height: 500, alignment: .center)
                Spacer()
            }
        }
        .padding()
        .background(RectGetter(rect: $barRect))
    }
    
    var barChart: some View {
        VStack(alignment: .leading) {
            HStack {
                Spacer()
                BarChartView(data: data, labels: chartLabels, accentColor: Color.orange, axisColor: Color.gray, showGrid: true, gridColor: Color.gray, spacing: 10)
                    .frame(width: 600, height: 500, alignment: .center)
                Spacer()
            }
        }
        .padding()
        //.background(RectGetter(rect: $barRect))
        .onTapGesture {
            print(self.barRect)
            //self.barImage = UIApplication.shared.windows[0].rootViewController?.view.asImage(rect: self.barRect)
        }
    }
    
    var detail: some View {
        VStack(alignment: .leading) {
            Text("Detail")
                .font(.title2)
                .foregroundColor(.gray)
                .padding()
            DetailView()
        }
    }
    
    var submitReportButton: some View {
        HStack {
            Spacer()
            Button {
                print("submit report")
                showReportSubView.toggle()
            } label: {
                Text("Submit Report")
                    .padding()
                    .foregroundColor(Color.white)
                    .background(RoundedRectangle(cornerRadius: 25).fill(Color.orange))
            }
            Spacer()
        }
        .padding()
    }
    
    var disclaimer: some View {
        Text("The result of this screener does not determine if the student/patient has any kind of language or articulation related disability. It provides a quick indication that further evaluation could be needed.")
            .padding()
    }
}

struct CommentsEntry: View {
    //@State private var comments = ""
    @Binding var comments: String
    
    var body: some View {
        VStack {
            HStack {
                Text("Other Comments")
                    .foregroundColor(.gray)
                Spacer()
            }
            ZStack {
                TextEditor(text: $comments)
                    //.frame(minHeight: 100)
                Text(comments).opacity(0).padding(.all, 8)
            }
            .shadow(radius: 1)
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ReportView()
    }
}
