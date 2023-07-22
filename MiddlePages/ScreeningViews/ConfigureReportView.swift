//
//  ConfigureReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/3/23.
//

import SwiftUI
import Charts


struct ConfigureReportView: View {
    @StateObject var session: SessionModel
    
    var body: some View {
        ZStack {
            Color.gradientBackground.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 40) {
                    Text("Configure Report")
                        .bold()
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(.top, 50)
                   WeakestCategoriesView(session: session)
                    
                    HStack(spacing: 40) {
                        
                    QuestionsNotAnswered()
                    TotalScore()
                    }
                    
                    nextButton
                }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
            }
        }
    }
}

struct WeakestCategoriesView: View {
    @StateObject var session: SessionModel
    @State var selectedTimeRange: String = "Past 3 months"
    @State var selectedCategory: String = "Weakest Category"
    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
    let weakestCategories = ["Weakest Category", "Weakest Two Categories", "Weakest Three Categories"]
    
    
    let chartData: [ChartAndGraphModel] = [
        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)
]

    var body: some View  {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white)
                .frame(width: 717, height: 450)
            VStack {
                HStack {
                    Menu {
                        Picker("Weakest Categories", selection: $selectedCategory) {
                            ForEach(weakestCategories, id: \.self) {
                                Text("\($0)")
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedCategory)
                                .bold()
                                .font(.custom("InriaSans-Bold", size: 18))
                                .foregroundColor(.black)
                                .padding()
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.black)
                                .padding(.trailing, 10)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)
                        .padding(.leading, 30)
                    }.padding(.leading, 150)
                    Spacer().frame(width: 85)
                        OptOutButtonViewModel(isChecked: $session.report.weakestCategoriesIsOptedOut)
                    
                                 }.shadow(radius: 0)
                Picker("Time range", selection: $selectedTimeRange) {
                    ForEach(timeRange, id: \.self) {
                        Text("\($0)")
                    }
                }.pickerStyle(.segmented).cornerRadius(10)
                    .colorMultiply(.orange)
                    .frame(width: 700)
                Chart {
                    ForEach(chartData) { data in
                        BarMark(
                            x: .value("Score", data.category),
                            y: .value("Category", data.categoryPercentage)
                        ).foregroundStyle(
                            data.categoryPercentage < 30 ? Color.orange :
                                data.categoryPercentage < 80  ? Color.blue : Color.green
                        ).cornerRadius(10)
                        RuleMark(y: .value("Needs to improve", 25))
                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
                            .foregroundStyle(Color.red)
                            .annotation(alignment: .trailing) {
                                Text("Needs to improve")                                    .font(.custom("InriaSans-Bold", size: 14))
                            }
                        RuleMark(y: .value("Needs to improve", 50))
                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
                            .foregroundStyle(Color.blue)
                            .annotation(alignment: .trailing) {
                                Text("Good")                                    .font(.custom("InriaSans-Bold", size: 14))
                                    
                            }
                        RuleMark(y: .value("Needs to improve", 80))
                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
                            .foregroundStyle(Color.green)
                            .annotation(alignment: .trailing) {
                                Text("Excellent")
                                    .font(.custom("InriaSans-Bold", size: 14))
                            }
                    }
       
                }.frame(width: 700, height: 300)
            }
        }.shadow(radius: 5)
    }
}

struct QuestionsNotAnswered: View {
    
    var body: some View {
        Rectangle()
            .fill(.white)
            .frame(width: 407, height: 350).cornerRadius(24)
            .overlay(
                VStack {
                    Text("Questions Not Answered")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(.top, -20)
                        .padding()
                    Rectangle()
                        .fill(Color(red: 248/250, green: 129/250, blue: 20/250, opacity: 0.4))
                        .frame(width: 225, height: 90).cornerRadius(30)
                        .overlay(
                            Text("14/100")
                                .font(.custom("InriaSans-Regular", size: 35))
                        )
                    Text("Total Score")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding()
                    
                    Rectangle()
                        .fill(Color(red: 52/250, green: 199/250, blue: 89/250, opacity: 0.4))
                        .frame(width: 225, height: 90).cornerRadius(30)
                        .overlay(
                            Text("10/100")
                                .font(.custom("InriaSans-Regular", size: 35))
                        )
                }
            )
        .shadow(radius: 5)
    }
}

struct TotalScore: View {
    @State var totalScore: Int = 79
    
    var body: some View {
        Rectangle()
            .fill(.white)
            .frame(width: 267, height: 350).cornerRadius(24)
            .overlay(
                VStack {
                    Text("Total")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(.top, -30)
                    Circle()
                        .fill(Color(red: 50/250, green: 166/250, blue: 249/250, opacity: 0.4))
                        .frame(width: 150, height: 150)
                        .overlay(
                            Text("\(totalScore)%")
                                .font(.custom("InriaSans-Regular", size: 40))
                        )
                    if totalScore >= 80  {
                        Text("PASS")
                            .font(.custom("InriaSans-Regular", size: 35))
                            .foregroundColor(.green)
                            .padding()
                    } else {
                        Text("FAIL")
                            .font(.custom("InriaSans-Regular", size: 35))
                            .foregroundColor(.red)
                            .padding()
                    }
                }
            )
            .shadow(radius: 5)
    }
}


extension ConfigureReportView {
    var nextButton: some View {
        HStack {
            Spacer().frame(maxWidth: 600)
            NavigationLink(destination: ReportMenuView(session: session)) {
                // Next button to navigate to the ScreeningReportView
                HStack(spacing: 5) {
                    Text("Next")
                        .font(.custom("InriaSans-Regular", size: 25))
                        .foregroundColor(.white)
                        .padding(.bottom, 5)
                    
                    Image(systemName: "chevron.right")
                        .font(.custom("InriaSans-Regular", size: 25))
                        .foregroundColor(.white)
                }.frame(width: 115, height: 53, alignment: .center)
                    .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
                    .padding(.top, 20)
            }
        }
    }
}

struct ConfigureReportView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = SessionModel()
        sesion.loadData(bundleName: "modular")
        return ConfigureReportView(session: sesion)
    }
}
