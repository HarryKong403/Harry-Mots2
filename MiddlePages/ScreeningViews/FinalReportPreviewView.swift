//
//  ScreeningFinalReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 7/1/23.
//

import SwiftUI
import SwiftUICharts
import Charts

struct FinalReportPreviewView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var configureOrderViewModel: ConfigureOrderViewModel
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    @State private var showSubjectiveView = false
    
    let chartData: [ChartAndGraphModel] = [
        .init(category: "Reflexes", categoryPercentage: 90, color: .blue ),
        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
        .init(category: "Movement", categoryPercentage: 70, color: .purple),
        .init(category: "Grasping", categoryPercentage: 35, color: .red),
        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
    ]
    
    let remarks: [String] = ["Needs to improve", "Good", "Excellent"]
    
// Don't know why this is here....Romaric
//    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
//        Text("\(question.title): \(Int(question.answer))")
//    }
//
    var body: some View {
        
        let configureGraph = ConfigureReportView()
        let testScore = TestScoresView()
        
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 30) {
                    VStack(spacing: 30) {
                        finalReportHeader
                        
                        specialists
                        
                        subjectiveAnalysis
                        
                        subjectiveScoring
                    }
                
                    if sessionViewModel.weakestChartIsChecked{
                        WeakestCategoriesView()
                    }
                    
                    
                      //  QuestionsNotAnswered()
                        //TotalScore()
                    
                        
                        if sessionViewModel.totalScoreIsChecked{
                            testScore.score
                        }
                    
                    HStack{
                        
                        if sessionViewModel.unansweredQuestionsIsChecked{
                            configureGraph.unansweredQuestions
                                .padding(.leading, 30)
                                .padding(.trailing, 30)
                        }
                            
                        if sessionViewModel.strengthIsChecked{
                                configureGraph.strength
                        }
                        
                    }
                    
                        ForEach(configureOrderViewModel.OrderItems.indices, id: \.self) { index in
                            let item = configureOrderViewModel.OrderItems[index]
                            switch item.name {
                                case "Subjective Scoring" where configureOrderViewModel.subjectiveScoringIsChecked:
                                    subjectiveScoring
                                case "Bar Chart" where configureOrderViewModel.barChartIsChecked:
                                    configureGraph.barChart
                                case "Scatter Plot" where configureOrderViewModel.scatterPlotIsChecked:
                                    configureGraph.scatterChart
                                case "Pie Chart" where configureOrderViewModel.pieChartIsChecked:
                                    pieChart
                                case "Attention, Emotion & Social Functioning" where configureOrderViewModel.attentionIsChecked:
                                    attentionAndEmotion
                                case "Risk Summary" where configureOrderViewModel.riskSummaryIsChecked:
                                    riskSummary
                                case "Summary of Conclusion" where configureOrderViewModel.SummaryOfConclusionIsChecked:
                                    summaryOfConclusions
                                case "Further Testing and Recommendation" where configureOrderViewModel.furtherTestingIsChecked:
                                    furtherTasksAndRecommendations
                                case "Technology details(AAC device i.e)" where configureOrderViewModel.technologyDetailsIsChecked:
                                    technologyDetails
                                case "Weakest Categories" where sessionViewModel.weakestChartIsChecked:
                                    WeakestCategoriesView()
//                                case "Test Scores" where configureOrderViewModel.totalScoreIsChecked:
//                                    resultDetailsView.score
                                default:
                                    EmptyView()
                            }
                        }
                    
                    VStack(alignment: .leading) {
                        additionalComments
                        
                        observationImpressionComments
                        
                        attentionAndEmotion
                        
                        riskSummary
                        
                        summaryOfConclusions
                        
                        furtherTasksAndRecommendations
                        
                        technologyDetails
                        
                    }
//
//                    if sessionViewModel.weakestChartIsChecked{
//                        WeakestCategoriesView()
//                    }
//
//                    HStack{
//
//                        if sessionViewModel.unansweredQuestionsIsChecked{
//                            resultDetailsView.unansweredQuestions
//                                .padding(.leading, 30)
//                                .padding(.trailing, 30)
//                        }
//
//                        if sessionViewModel.strengthIsChecked {
//                            resultDetailsView.strength
//

                }
                generateButton
                }.padding()
            }
        }
    }

extension FinalReportPreviewView {
    var finalReportHeader: some View {
        VStack {
            Text("Final Report(Preview) ")
                .font(.custom("InriaSans-bold", size: 46))
                .padding(.bottom, 40)
            ZStack {
                Circle()
                    .fill(Color("ui-commentBackground"))
                    .frame(width: 200)
                Image(uiImage: sessionViewModel.profile.profilePicture)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 200)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 4))
            }
            Text(sessionViewModel.profile.firstName)
                .font(.custom("InriaSans-bold", size: 36))
            
            VStack(alignment: .leading) {
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Date of Birth: \(sessionViewModel.profile.birthday.formatted(date: .long, time: .omitted))")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Age: \(sessionViewModel.profile.age)")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Grade: \(sessionViewModel.profile.grade.rawValue)")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                VStack {
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Organization Name: \(sessionViewModel.profile.organization)")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        
                        Text("Location: \(sessionViewModel.profile.room_department)")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("State/Province:  \(sessionViewModel.profile.screeningLocationState)")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("City:  \(sessionViewModel.profile.screeningLocationCity)")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Parent/Guardian1:  \(sessionViewModel.profile.teacher_pcpFirstName)  \(sessionViewModel.profile.teacher_pcpLastName)")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Parent/Guardian2:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                }
            }
        }.padding(.vertical)
    }
}

extension FinalReportPreviewView {
    var specialists: some View {
        VStack(alignment: .leading) {
            Text("Specialists")
                .font(.custom("InriaSans-Bold", size: 26))
            HStack {
                HStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 50)
                        .overlay(
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 25)
                        )
                        .padding(.bottom, 30)
                    VStack(alignment: .leading){
                        Text("Name:  \(sessionViewModel.profile.specialistFirstName)  \(sessionViewModel.profile.specialistLastName)")
                            .padding(.vertical, 5)
                            .font(.custom("InriaSans-Regular", size: 20))
                        Text("Specialist type: \n Unknown")
                            .font(.custom("InriaSans-Regular", size: 20))
                    }
                }.padding(.trailing)
                HStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 50)
                        .overlay(
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 25)
                        )
                        .padding(.bottom, 30)
                    VStack(alignment: .leading) {
                        Text("Name: Tony Parker")
                            .padding(.vertical, 5)
                            .font(.custom("InriaSans-Regular", size: 20))
                        Text("Specialist type: \n Unknown")
                            .font(.custom("InriaSans-Regular", size: 20))
                    }
                }.padding(.horizontal)
                
                HStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 50)
                        .overlay(
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 25)
                        )
                        .padding(.bottom, 30)
                    VStack(alignment: .leading) {
                        Text("Admin/Case manager")
                            .padding(.vertical, 5)
                            .font(.custom("InriaSans-Regular", size: 20))
                        Text("Name: Unknown")
                            .font(.custom("InriaSans-Regular", size: 20))
                    }
                }.padding(.horizontal)
            }
        }
    }
}

extension FinalReportPreviewView {
    var subjectiveAnalysis: some View {
        return Text("A \(sessionViewModel.selectedMood.lowercased()) \(sessionViewModel.profile.firstName) in a \(sessionViewModel.selectedShirtColor.lowercased()) shirt was screened for gross and fine motor skills. He scored 61/90 indicating that 67% of the questions were answered correctly. Fine motor skills tasks were included in this screening."
        )
        .font(.custom("InriaSans-Regular", size: 28))
    }
}

extension FinalReportPreviewView {
    var subjectiveScoring: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Subjective Scoring")
                    .font(.custom("InriaSans-Bold", size: 25))
                Spacer().frame(maxWidth: 400)
                
                NavigationLink(destination: SubjectiveView()) {
                    Text("Modify Score")
                        .font(.custom("InriaSans-Bold", size: 22))
                        .foregroundColor(.black)
                        .padding(.vertical, 5)
                        .padding(.horizontal, 15)
                        .background(Color("ui-commentBackground"))
                        .cornerRadius(10)
                }.padding(.trailing)
                    
            }.padding(.horizontal)
            HStack(spacing: 60) {
                VStack {
                    HStack {
                        Text("Independent Movement")
                            .font(.custom("InriaSans-Bold", size: 18))
                            .frame(width: 200)
                        Image(systemName: "info.circle.fill")
                            .resizable()
                            .foregroundColor(Color.gray)
                            .font(.system(size: 25))
                            .frame(width: 15, height: 15)
                    }
                    ZStack {
                        Circle()
                            .fill(Color(red: 248/250, green: 214/250, blue: 99/250, opacity: 1.0))
                            .frame(width: 110)
                        if let report = sessionViewModel.report {
                            Text("\(Int(report.subjectiveAssessment.performance1.answer))/10")
                                .font(.custom("InriaSans-Bold", size: 28))
                        }
                    }
                }.padding(.horizontal, 10)
                    
                VStack {
                    HStack {
                        Text("Adaptation Skill level")
                            .font(.custom("InriaSans-Bold", size: 18))
                            .frame(width: 170)
                        Image(systemName: "info.circle.fill")
                            .resizable()
                            .foregroundColor(Color.gray)
                            .font(.system(size: 25))
                            .frame(width: 15, height: 15)
                    }
                    ZStack {
                        Circle()
                            .fill(Color(red: 232/250, green: 130/250, blue: 127/250, opacity: 1.0))
                            .frame(width: 110)
                        if let report = sessionViewModel.report {
                            Text("\(Int(report.subjectiveAssessment.performance2.answer))/10")
                                .font(.custom("InriaSans-Bold", size: 28))
                        }
                    }
                }.padding(.trailing)
                VStack {
                    HStack {
                        Text("Intelligibility")
                            .font(.custom("InriaSans-Bold", size: 18))
                            .frame(width: 105)
                        Image(systemName: "info.circle.fill")
                            .resizable()
                            .foregroundColor(Color.gray)
                            .font(.system(size: 25))
                            .frame(width: 15, height: 15)
                    }
                    ZStack {
                        Circle()
                            .fill(Color(red: 191/250, green: 225/250, blue: 167/250, opacity: 1.0))
                            .frame(width: 110)
                        if let report = sessionViewModel.report {
                            Text("\(Int(report.subjectiveAssessment.performance3.answer))/10")
                                .font(.custom("InriaSans-Bold", size: 28))
                        }
                    }
                }.padding(30)
            }.background(Color.white)
                .cornerRadius(30)
        }.padding(.vertical)
    }
}

extension FinalReportPreviewView{
    var barChart: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .frame(maxWidth: 700, minHeight: 400)
            VStack {
                Text("Bar Chart")
                Chart {
                    ForEach(chartData) { data in
                        BarMark(
                            x: .value("Score", data.category),
                            y: .value("Category", data.categoryPercentage)
                        ).foregroundStyle(by: .value("Category", data.category))
                    }
                }.frame(maxWidth: 500, minHeight: 300, maxHeight: 300)
                    .chartYAxis {
                        AxisMarks(position: .leading) { mark in
                            AxisValueLabel()
                            AxisGridLine()
                        }
                    }
                    .chartXAxis{}
                
            }.shadow(radius: 5)
        }
    }
}

extension FinalReportPreviewView {
    var pieChart: some View {
        Group {
            ZStack {
                if #available(iOS 17.0, *) {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white)
                        .frame(maxWidth: 700, minHeight: 400)
                   Text("Pie chart available in xcode 15")
#warning("Pie chart available in xcode 15")
                    VStack {
                        Text("Pie Chart")
                        Chart(chartData) { data in
//                            SectorMark(
//                                angle: .value("Pie Chart", data.categoryPercentage), angularInset: 1.7
//                            )
//                            .foregroundStyle(by: .value("Category", data.category))
//                            .cornerRadius(3)
//
                        }.frame(maxWidth: 350, minHeight: 330, maxHeight: 330)
                    }
                    } else {
                        // Fallback on earlier versions
                        Text("Pie chart available in xcode 15")
                    }
            }
        }
    }
}

extension FinalReportPreviewView{
    var scatterChart: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .frame(maxWidth: 700, minHeight: 400)
            VStack {
                Text("Scatter Plot")
                Chart {
                    ForEach(chartData) { data in
                        PointMark(
                            x: .value("Score", data.category),
                            y: .value("Category", data.categoryPercentage)
                        ).foregroundStyle(by: .value("Category", data.category))
                    }
                }   .frame(maxWidth: 500, minHeight: 300, maxHeight: 300)
                    .chartYAxis {
                        AxisMarks(position: .leading)
                    }
                    .chartXAxis{}
                
            }.shadow(radius: 5)
        }
    }
}


extension FinalReportPreviewView {
    var additionalComments: some View {
        VStack(alignment: .leading) {
            Text("Additional Comments")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding(.top, 20)
            Text(AttributedString(sessionViewModel.additionalCommentsText))
                .font(.custom("InriaSans-Regular", size: 24))
                .padding()
                .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                .background(Color("ui-commentBackground")).cornerRadius(10)
        }
    }
}


extension FinalReportPreviewView {
    var observationImpressionComments: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.observationImpressionCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Observation & Impression Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.observationImpressionText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}


extension FinalReportPreviewView {
    var  attentionAndEmotion: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut {
                EmptyView()
            } else {
                Text("Attention, Emotional and Social Functioning")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.attentionSocialEmotionalFunctioningText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

extension FinalReportPreviewView {
    var riskSummary: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.riskSummaryIsOptedOut {
                EmptyView()
            } else {
                Text("Risk Summary")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.riskSummaryText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

extension FinalReportPreviewView{
    var summaryOfConclusions: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.summaryOfConclusionsIsOptedOut {
                EmptyView()
            } else {
                Text("Summary of Conclusions")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.summaryOfConclusionsText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}


extension FinalReportPreviewView {
    var furtherTasksAndRecommendations: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.furtherTasksAndRecommendationsIsOptedOut {
                EmptyView()
            } else {
                Text("Further Tasks and Recommendations")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.furtherTasksAndRecommendationsText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}


extension FinalReportPreviewView {
    var technologyDetails: some View {
        VStack(alignment: .leading) {
            if sessionViewModel.technologyDetailsIsOptedOut {
                EmptyView()
            } else {
                Text("Technology Details")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.technologyDetailsText))
                    .font(.custom("InriaSans-Regular", size: 24))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}


extension FinalReportPreviewView {
    var generateButton: some View {
        NavigationLink(destination: FinalReportView()) {
            Text("Generate")
                .font(.custom("InriaSans-Regular", size: 36))
                .foregroundColor(.white)
                .frame(width: 150, height: 40)
                .background(Color.gray).cornerRadius(5)
        }.padding()
    }
}




struct FinalReportPreviewView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            previewForDevice("iPad mini (6th generation)")
            previewForDevice("iPad Air (5th generation)")
            previewForDevice("iPad Pro (11-inch) (4th generation)")
            // Add more preview functions for additional devices
        }
    }
    static let configureOrderViewModel: ConfigureOrderViewModel = ConfigureOrderViewModel(OrderItems: [ConfigureOrderModel(name: "Subjective Scoring")])
    static func previewForDevice(_ device: String) -> some View {
        FinalReportPreviewView()
            .environmentObject(configureOrderViewModel)
            .environmentObject(SessionViewModel())
            .previewDevice(PreviewDevice(rawValue: device))
            .previewDisplayName(device)
    }
    
}
