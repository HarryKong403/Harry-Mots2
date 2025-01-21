//
//  ScreeningFinalReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 7/1/23.
//

import SwiftUI
//import SwiftUICharts
import Charts

struct FinalReportPreviewView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var configureOrderViewModel: ConfigureOrderViewModel
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @Binding var scatImage: UIImage?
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

//MARK: Main Body
    var body: some View {
        
        let configureGraph = ConfigureReportView(scatImage: $scatImage)
            .environmentObject(sessionViewModel)
//        let testScore = TestScoresView()
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 30) {
                    VStack(spacing: 30) {
                        finalReportHeader
                        
                        specialists
                        
                        subjectiveAnalysis
                        
                    }
                    
                    if let _ = sessionViewModel.model {
                        TotalScoreView().environmentObject(sessionViewModel)
                    }
                    
                    
                    HStack {
                        
                        if sessionViewModel.unansweredQuestionsIsChecked{
                            //                            configureGraph.unansweredQuestions
                            //                                .padding(.leading, 30)
                            //                                .padding(.trailing, 30)
                        }
                        
                        if sessionViewModel.strengthIsChecked{
                            //configureGraph.strength
                        }
                        
                    }
                    //                        ForEach(configureOrderViewModel.OrderItems.indices, id: \.self) { index in
                    //                            let item = configureOrderViewModel.OrderItems[index]
                    //                            switch item.name {
                    //                                case "Subjective Scoring" where configureOrderViewModel.subjectiveScoringIsChecked:
                    //                                    subjectiveScoring
                    //                                case "Bar Chart" where configureOrderViewModel.barChartIsChecked:
                    //                                    configureGraph.barChart
                    //                                case "Scatter Plot" where configureOrderViewModel.scatterPlotIsChecked:
                    //                                    configureGraph.scatterChart
                    //                                case "Pie Chart" where configureOrderViewModel.pieChartIsChecked:
                    //                                    pieChart
                    //                                case "Attention, Emotion & Social Functioning" where configureOrderViewModel.attentionIsChecked:
                    //                                    attentionAndEmotion
                    //                                case "Risk Summary" where configureOrderViewModel.riskSummaryIsChecked:
                    //                                    riskSummary
                    //                                case "Summary of Conclusions" where configureOrderViewModel.SummaryOfConclusionIsChecked:
                    //                                    summaryOfConclusions
                    //                                case "Further Testing and Recommendation" where configureOrderViewModel.furtherTestingIsChecked:
                    //                                    furtherTasksAndRecommendations
                    //                                case "Technology Details" where configureOrderViewModel.technologyDetailsIsChecked:
                    //                                    technologyDetails
                    //                                case "Weakest Category" where configureOrderViewModel.weakestChartIsChecked:
                    //                                    WeakestCategoriesView()
                    //                                case "Observations & Impressions" where configureOrderViewModel.ObservationsIsChecked:
                    //                                    observationImpressionComments
                    //                                case "Additional Comments" where configureOrderViewModel.additionalComments:
                    //                                    additionalComments
                    ////                                case "Test Scores" where configureOrderViewModel.totalScoreIsChecked:
                    ////                                    resultDetailsView.score
                    //                                default:
                    //                                    EmptyView()
                    //                            }
                    //                        }.onAppear {
                    //                            print(configureOrderViewModel.attentionIsChecked)
                    //                        }
                }
                FinalReportView()
                generateButton
                Button(action: {
                            let csvString = sessionViewModel.getCSVFromJSON()
                            sessionViewModel.CSV = csvString
                            shareCSVFile(csvString: csvString!)
                        }) {


                            Text("Save to CSV File")
                                .font(.custom("InriaSans-Regular", size: 18))
                                .foregroundColor(.white)
                                .frame(width: 150, height: 40)
                                .padding(10)
                                .background(Color.gray)
                                .cornerRadius(10)
                        }
            

                if scatImage != nil {
                    Image(uiImage: scatImage!)

                }
                
                }.padding()
            }
        }
    
    private func shareCSVFile(csvString: String) {
        guard let tempURL = createTemporaryCSVFile(with: csvString) else { return }
        
        let activityViewController = UIActivityViewController(activityItems: [tempURL], applicationActivities: nil)
        
        if let rootViewController = UIApplication.shared.windows.first?.rootViewController {
            // iPad-specific settings for the popover
            if let popoverController = activityViewController.popoverPresentationController {
                popoverController.sourceView = rootViewController.view // Set the source view
                popoverController.sourceRect = CGRect(x: rootViewController.view.bounds.midX,
                                                      y: rootViewController.view.bounds.midY,
                                                      width: 0,
                                                      height: 0) // Center the popover
                popoverController.permittedArrowDirections = [] // No arrow for the popover
            }
            
            rootViewController.present(activityViewController, animated: true, completion: nil)
        }
    }

    
    private func createTemporaryCSVFile(with content: String) -> URL? {
        let tempDirectory = FileManager.default.temporaryDirectory
        
        // Safe filename
        let fileName = "Session-\(Date().sanitizedFormatted()).csv"
        let fileURL = tempDirectory.appendingPathComponent(fileName)
        
        do {
            try content.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Error saving CSV file: \(error.localizedDescription)")
            return nil
        }
    }
}
// Date formatting extension with sanitized filename
extension Date {
    func sanitizedFormatted() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
        let formattedString = formatter.string(from: self)
        
        // Replace invalid characters for filenames
        let sanitizedString = formattedString.replacingOccurrences(of: ":", with: "-")
        return sanitizedString
    }
}
//MARK: Final Report Header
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
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Age: \(sessionViewModel.profile.age)")
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(10)
                }
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color("ui-commentBackground"))
                        .cornerRadius(10)
                    Text("Grade: \(sessionViewModel.profile.grade.rawValue)")
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(10)
                }
                VStack {
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Organization Name: \(sessionViewModel.profile.organization)")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        
                        Text("Location: \(sessionViewModel.profile.room_department)")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("State/Province:  \(sessionViewModel.profile.screeningLocationState)")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("City:  \(sessionViewModel.profile.screeningLocationCity)")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Parent/Guardian1:  \(sessionViewModel.profile.teacherPcpFirstName)  \(sessionViewModel.profile.teacherPcpLastName)")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color("ui-commentBackground"))
                            .cornerRadius(10)
                        Text("Parent/Guardian2:")
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(10)
                    }
                }
            }
        }.padding(.vertical)
    }
}

//MARK: Specialists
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

//MARK: Subjective Analysis
extension FinalReportPreviewView {
    var subjectiveAnalysis: some View {
        return Text("A \(sessionViewModel.selectedMood == "Select Mood" ? "" : sessionViewModel.selectedMood.lowercased()) \(sessionViewModel.profile.firstName) in a \(sessionViewModel.selectedShirtColor == "Select Shirt Color" ? "" : sessionViewModel.selectedShirtColor.lowercased()) shirt was screened for gross and fine motor skills. He scored 61/90 indicating that 67% of the questions were answered correctly. Fine motor skills tasks were included in this screening."
        )
        .font(.custom("InriaSans-Regular", size: 28))
    }
}

//MARK: Subjective Scoring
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

//MARK: Bar Chart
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

//MARK: Pie Chart
extension FinalReportPreviewView {
    var pieChart: some View {
        Group {
            ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white)
                        .frame(maxWidth: 700, minHeight: 400)
                    VStack {
                        Text("Pie Chart")
                        Chart(chartData) { data in

                            SectorMark(
                                angle: .value("Pie Chart", data.categoryPercentage), angularInset: 1.7
                            )
                            .foregroundStyle(by: .value("Category", data.category))
                            .cornerRadius(3)


                        }.frame(maxWidth: 350, minHeight: 330, maxHeight: 330)
                    }
            }
        }
    }
}

//MARK: Scatter Chart
extension FinalReportPreviewView{
    var scatterChart: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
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

//MARK: Additional Comments
extension FinalReportPreviewView {
    var additionalComments: some View {
        VStack(alignment: .leading) {
            Text("Additional Comments")
                .font(.custom("InriaSans-Bold", size: 26))
                .padding(.top, 20)
            Text(AttributedString(sessionViewModel.additionalCommentsText))
                .font(.custom("InriaSans-Regular", size: 48))
                .padding()
                .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                .background(Color("ui-commentBackground")).cornerRadius(10)
        }
    }
}

//MARK: observations & Impressions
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.largeObjectManipulationCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Large Object Manipulation Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.largeObjectManipulationText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.stationaryCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Stationary Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.stationaryText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.locomotionCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Locomotion Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.locomotionText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.movementCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Movement Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.movementText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.graspingCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Grasping Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.graspingText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.visualMotorIntegrationCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Visual Motor Integration Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.visualMotorIntegrationText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
            
            if sessionViewModel.reflexCommentsIsOptedOut {
                EmptyView()
            } else {
                Text("Reflex Comments")
                    .font(.custom("InriaSans-Bold", size: 26))
                    .padding(.top, 20)
                Text(AttributedString(sessionViewModel.reflexText))
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}


//MARK: Attention & Emotion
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

//MARK: Risk Summary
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

//MARK: Summary of Conclusions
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

//MARK: Further Tasks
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

//MARK: Technology Details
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
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding()
                    .frame(maxWidth: 695, minHeight: 200, alignment: .topLeading)
                    .background(Color("ui-commentBackground")).cornerRadius(10)
            }
        }
    }
}

//MARK: Generate Button
extension FinalReportPreviewView {
    var generateButton: some View {
        NavigationLink(destination: FinalReportView()) {
            Text("Generate")
                .font(.custom("InriaSans-Regular", size: 24))
                .foregroundColor(.white)
                .frame(width: 150, height: 40)
                .padding(10)
                .background(Color.gray).cornerRadius(10)
               
        }.padding()
    }
}


