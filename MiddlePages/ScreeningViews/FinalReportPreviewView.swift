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
    @State private var scatterChartIsChecked = false
    @State private var pieChartIsChecked = true
    @State private var radarChartIsChecked = false
    @State private var allCategoriesIsChecked = false
    @State private var worseThreeIsChecked = false
    
    let diagramTypes = ["Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
    
    var diagramStates: [String: Binding<Bool>] {
        [
            "Bar Chart": $barChartIsChecked,
            "Scatter Chart": $scatterChartIsChecked,
            "Pie Chart": $pieChartIsChecked,
            "Radar Chart": $radarChartIsChecked
        ]
    }
    
    let chartData: [ChartAndGraphModel] = [
        .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
        .init(category: "Movement", categoryPercentage: 70, color: .purple),
        .init(category: "Grasping", categoryPercentage: 35, color: .red),
        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
    ]
    
    let remarks: [String] = ["Needs to improve", "Good", "Excellent"]
    
    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
        Text("\(question.title): \(Int(question.answer))")
    }
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
                VStack {
                    finalReportHeader
                    
                    specialists
                    
                    diagrams
                    
                    if !session.report.weakestCategoriesIsOptedOut {
                        WeakestCategoriesView(session: session)
                            .disabled(true)
                            .padding()
                    }
                    
                    HStack(spacing: 35) {
                        QuestionsNotAnswered()
                        TotalScore()
                    }
                    HStack{
                    
                        if barChartIsChecked {
                            barChart
                        }
                    }.padding(.vertical)
                    if pieChartIsChecked {
                        pieChart
                    }
                    VStack(alignment: .leading) {
                        Section {
                            ForEach(session.report.subjectiveAssessment.questions, id: \.title) { question in
                                self.subjectiveQuestion(question)
                            }
                        } header: {
                            Text("Subjective")
                        }
                        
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
extension FinalReportPreviewView {
    var diagrams: some View {
        VStack {
            Text("Diagrams: ")
                .font(.custom("InriaSans-bold", size: 36))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
             
            HStack {
                Text("Types:")
                    .font(.custom("InriaSans-Bold", size: 28))
                    .padding(.trailing)
                ForEach(diagramTypes, id: \.self) { diagram in
                    if let isChecked = diagramStates[diagram] {
                      CheckBoxViewModel(isChecked: isChecked)
                        
                        Text(diagram)
                            .font(.custom("InriaSans-Regular", size: 22))
                            .padding(.trailing)
                            .onTapGesture {
                                isChecked.wrappedValue.toggle()
                            }
                    }
                }
            Spacer()
            }
            HStack {
                Text("Categories: ")
                    .font(.custom("InriaSans-Bold", size: 28))
                    .padding(.trailing)
              CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
                Text("All")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .padding(.trailing)
              CheckBoxViewModel(isChecked: $worseThreeIsChecked)
                Text("Worse Three")
                    .font(.custom("InriaSans-Regular", size: 22))
                
                Spacer()
            }
               
        }
        .padding(.leading, 20)
    }
}

extension FinalReportPreviewView {
    var finalReportHeader: some View {
        VStack {
            Text("Final Report ")
                .font(.custom("InriaSans-bold", size: 46))
                .padding(.bottom, 40)
          
                Circle()
                    .fill(Color("ui-commentBackground"))
                    .frame(width: 100)
                    .overlay(
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70)
                    )
                Text("Myelin")
                    .font(.custom("InriaSans-bold", size: 36))
        
           
            HStack(spacing: 250) {
                VStack(alignment: .leading) {
                    Text("Date of Birth")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    
                    Text("Age")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    Text("State/Province")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    
                    Text("Parent/Guardian1")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    
                    Text("Grade")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                }
                
                VStack(alignment: .leading) {
                    Text("Organization Name")
                        .font(.custom("InriaSans-bold", size: 26))
                        
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    
                    Text("Location")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    Text("City")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    Text("Parent/Guardian2")
                        .font(.custom("InriaSans-bold", size: 26))
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                        .frame(maxWidth: 200, minHeight: 30)
                    
                }
            }.padding(.vertical)
        }
    }
}

extension FinalReportPreviewView{
    var barChart: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)
                    .frame(width: 407, height: 350)
                Chart {
                    ForEach(chartData) { data in
                        BarMark(
                            x: .value("Score", data.category),
                            y: .value("Category", data.categoryPercentage)
                        ).foregroundStyle(by: .value("Category", data.category))
                    }
                }.frame(width: 330, height: 300)
               
                 .chartXAxis{}
        
            }.padding(.horizontal, 25)
             .shadow(radius: 5)
        
        }
    }
}

extension FinalReportPreviewView{
    var pieChart: some View {
        VStack {
            Chart(chartData, id: \.chartData.category) { data in
                SectorMark(
                    angle: .value("Pie Chart", data.categoryPercentage)
                )
            }
         
        }
    }
}

extension FinalReportPreviewView {
    var specialists: some View {
        VStack(alignment: .leading) {
          //  Color("ui-commentBackground")
            Text("Specialists")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding()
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
                        Text("Specialist type: \n Unknown")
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
                        Text("Name: Tony Parker")
                            .padding(.vertical, 5)
                        Text("Specialist type: \n Unknown")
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
                        Text("Name: Unknown")
                    }
                }.padding(.horizontal)
             
            }
        }//.frame(maxWidth: 500)
        .cornerRadius(24)
        .shadow(radius: 5)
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
