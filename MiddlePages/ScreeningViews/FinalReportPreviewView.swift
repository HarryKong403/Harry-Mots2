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
    @StateObject var session: SessionModel
    
    @State private var technologyDetailsText = ""
    
    @State private var barChartIsChecked = true
    @State private var scatterChartIsChecked = true
    @State private var pieChartIsChecked = true
    @State private var radarChartIsChecked = false
    @State private var allCategoriesIsChecked = false
    @State private var worseThreeIsChecked = false
    
    
   // let diagramTypes = ["Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
    
    var diagramStates: [String: Binding<Bool>] {
        [
            "Bar Chart": $barChartIsChecked,
            "Scatter Chart": $scatterChartIsChecked,
            "Pie Chart": $pieChartIsChecked,
            "Radar Chart": $radarChartIsChecked
        ]
    }
    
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
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    
                    finalReportHeader
                    
                    specialists
                    
                    subjectiveAnalysis
                
                    if !session.report.weakestCategoriesIsOptedOut {
                        WeakestCategoriesView(session: session)
                            .disabled(true)
                    }
                    
                    HStack(spacing: 30) {
                      //  QuestionsNotAnswered()
                        //TotalScore()
                    }
                    
                    if barChartIsChecked {
                        barChart
                    }
                    
                    if scatterChartIsChecked {
                        scatterChart
                    }
                    
                    if pieChartIsChecked {
                        pieChart
                    }
                    
                    VStack(alignment: .leading) {
                        attentionAndEmotion
                        
                        riskSummary
                        
                        summaryOfConclusions
                        
                        furtherTasksAndRecommendations
                        
                        technologyDetails
                        
                        generateButton
                        
                    }
                }.padding()
            }
        }
    }
}
//extension FinalReportPreviewView {
//    var diagrams: some View {
//        VStack {
//            Text("Diagrams: ")
//                .font(.custom("InriaSans-bold", size: 36))
//                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
//
//            HStack {
//                Text("Types:")
//                    .font(.custom("InriaSans-Bold", size: 28))
//                    .padding(.trailing)
//                ForEach(diagramTypes, id: \.self) { diagram in
//                    if let isChecked = diagramStates[diagram] {
//                        CheckBoxViewModel(isChecked: isChecked)
//
//                        Text(diagram)
//                            .font(.custom("InriaSans-Regular", size: 22))
//                            .padding(.trailing)
//                            .onTapGesture {
//                                isChecked.wrappedValue.toggle()
//                            }
//                    }
//                }
//                Spacer()
//            }
//            HStack {
//                Text("Categories: ")
//                    .font(.custom("InriaSans-Bold", size: 28))
//                    .padding(.trailing)
//                CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
//                Text("All")
//                    .font(.custom("InriaSans-Regular", size: 22))
//                    .padding(.trailing)
//                CheckBoxViewModel(isChecked: $worseThreeIsChecked)
//                Text("Worse Three")
//                    .font(.custom("InriaSans-Regular", size: 22))
//
//                Spacer()
//            }
//
//        }
//        .padding(.leading, 20)
//    }
//}

extension FinalReportPreviewView {
    var finalReportHeader: some View {
        VStack {
            Text("Final Report(Preview) ")
                .font(.custom("InriaSans-bold", size: 46))
                .padding(.bottom, 40)
            
            Circle()
                .fill(Color("ui-commentBackground"))
                .frame(width: 170)
                .overlay(
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 200, height: 200, alignment: .center)
                        .foregroundColor(.gray)
                        .padding(.bottom, 20)
                )
            Text(session.profile.firstName)
                .font(.custom("InriaSans-bold", size: 36))
            
            VStack(alignment: .leading) {
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Date of Birth: \(session.profile.birthday.formatted(date: .long, time: .omitted))")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Age: \(session.profile.age)")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Grade: \(session.profile.grade.rawValue)")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(10)
                }
                VStack {
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Organization Name: ")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        
                        Text("Location:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("State/Province:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("City:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Parent/Guardian1:")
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
                        Text("Name: Romaric")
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
        let independentMovementScore = session.report.subjectiveAssessment.performance1.answer
        let adaptationSkillScore = session.report.subjectiveAssessment.performance2.answer
        let intelligibility = session.report.subjectiveAssessment.performance3.answer
        
        
        return Text("A \(session.selectedMood.lowercased()) Rick in a \(session.selectedShirtColor.lowercased()) shirt was seen for EVALUATION of Application Subtitle. He scored 61/90 indicating that 67% of the questions were answered correctly. His independent movement was as \(session.report.subjectiveAssessment.subjectiveLevels(performance: independentMovementScore)). His adaptation skill level was \(session.report.subjectiveAssessment.subjectiveLevels(performance: adaptationSkillScore)). His intelligibility was rated \(session.report.subjectiveAssessment.subjectiveLevels(performance: intelligibility)). Movement types of questions were included in this screening."
        )
        .font(.custom("InriaSans-Regular", size: 28))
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
    var technologyDetails: some View {
        VStack(alignment: .leading) {
            Text("Technology Details")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding(.top, 20)
            Rectangle()
                .fill(Color("ui-commentBackground"))
                .frame(width: 695, height: 200)
                .cornerRadius(10)
                .foregroundColor(.blue)
        }
    }
}

extension FinalReportPreviewView {
    var  attentionAndEmotion: some View {
        VStack(alignment: .leading) {
            if session.report.attentionSocialEmotionalFunctioningIsOptedOut {
                EmptyView()
            } else {
                Text("Attention, Emotional and Social Functioning")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(session.report.attentionSocialEmotionalFunctioningText)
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
            if session.report.riskSummaryIsOptedOut {
                EmptyView()
            } else {
                Text("Risk Summary")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(session.report.riskSummaryText)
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
            Text("Summary of conclusions")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding(.top, 20)
            Rectangle()
                .fill(Color("ui-commentBackground"))
                .frame(width: 695, height: 200)
                .cornerRadius(10)
                .foregroundColor(.blue)
        }
    }
}


extension FinalReportPreviewView {
    var furtherTasksAndRecommendations: some View {
        VStack(alignment: .leading) {
            Text("Further tasks and recommendations")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding(.top, 20)
            Rectangle()
                .fill(Color("ui-commentBackground"))
                .frame(width: 695, height: 200)
                .cornerRadius(10)
                .foregroundColor(.blue)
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
    
    static func previewForDevice(_ device: String) -> some View {
        let session = SessionModel()
        session.loadData(bundleName: "modular")
        
        
        return FinalReportPreviewView(session: session)
            .previewDevice(PreviewDevice(rawValue: device))
            .previewDisplayName(device)
    }
    
}
