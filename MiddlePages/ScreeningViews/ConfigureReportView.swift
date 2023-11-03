//
//  ConfigureReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/3/23.


import SwiftUI
import Charts
import SwiftUICharts
import WebKit


extension Color {
    static let forestGreen = Color(red: 34/255, green: 139/255, blue: 34/255)
    static let lightGray = Color(red: 152/255, green: 152/255, blue: 152/255)

    static let gradientBar = LinearGradient(
        gradient: Gradient(colors: [Color.lightGray, Color.forestGreen]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

struct ConfigureReportView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    @State var scoreValue: Float = 0.0

    let diagramTypes = ["Total Score", "Top Category Skipped", "Areas of Strength", "Bar Chart", "Scatter Plot", "Pie Chart", "Radar Chart", "Weakest Categories"]
    
        var diagramStates: [String: Binding<Bool>] {
            [
                "Bar Chart": $sessionViewModel.barChartIsChecked,
                "Scatter Plot": $sessionViewModel.scatterChartIsChecked,
                "Pie Chart": $sessionViewModel.pieChartIsChecked,
                "Radar Chart": $sessionViewModel.radarChartIsChecked
    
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


    var body: some View {

        ZStack {
            Color.gradientBackground.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 40) {
//                    HStack{
//                        Spacer()
//                        patientProfile
//                    }
                    
                    Text("Configure Report")
                        .bold()
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(.top, 50)
                    Text("View your Patients Score and Select which Charts to include in the Final Report")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(Color.gray)
                        .multilineTextAlignment(.center)
                        .frame(width: 600)
                    
                    diagrams
   
                        WeakestCategoriesView()
                    }
                    
                    if sessionViewModel.scatterChartIsChecked{
                        scatterChart
                        
                    }
                    
                    if sessionViewModel.barChartIsChecked {
                        barChart
                    }
//                if sessionViewModel.pieChartIsChecked {
//                    pieChart
//                }
            
            }
        }
    }
}

struct WeakestCategoriesView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    @State var selectedTimeRange: String = "Past 3 months"
    @State var selectedCategory: String = "Weakest Category"
    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]


    let chartData: [ChartAndGraphModel] = [
        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)

]

    var body: some View  {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white.opacity(0.6))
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
                    }

                                 }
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
                                Text("Good")
                                Text("Good")
                                    .font(.custom("InriaSans-Bold", size: 14))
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
        }
    }
}


extension ConfigureReportView {
    var nextButton: some View {
        HStack {
            Spacer().frame(maxWidth: 600)
            NavigationLink(destination: ReportMenuView()) {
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


extension ConfigureReportView {
    var diagrams: some View {
        VStack {

            HStack {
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
            }


            HStack {
                Spacer()
                CheckBoxViewModel(isChecked: $sessionViewModel.strengthIsChecked)
                CheckBoxViewModel(isChecked: $sessionViewModel.strengthIsChecked)
                Text("Areas of Strength")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .padding(.trailing)
                CheckBoxViewModel(isChecked: $sessionViewModel.unansweredQuestionsIsChecked)
                Text("Top Category Skipped")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .padding(.trailing)
//                CheckBoxViewModel(isChecked: $sessionViewModel.allCategoriesIsChecked)
//                Text("All")
//                    .font(.custom("InriaSans-Regular", size: 22))
//                    .padding(.trailing)
                Text("Weakest Categories")
                    .font(.custom("InriaSans-Regular", size: 22))

                Spacer()
            }
        }
        
        .padding(.leading, 20)
        .background(Color.black.opacity(0.1))
        .cornerRadius(30)
        .padding()
    }
}


extension ConfigureReportView{
    var barChart: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.black.opacity(0.08))
                    .frame(width: 700, height: 500)
                Chart {
                    ForEach(chartData) { data in
                        BarMark(
                            x: .value("Score", data.category),
                            y: .value("Category", data.categoryPercentage)
                        ).foregroundStyle(by: .value("Category", data.category))
                    }
                }.frame(width: 600, height: 400)

                 .chartXAxis{}

            }.padding(.horizontal, 25)


        }
    }
}


extension ConfigureReportView{
    var scatterChart: some View {
        ZStack {
            HStack{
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
                }
                .padding()
                .background(Color.white.opacity(0.5))
                .cornerRadius(30)
                
            }
        }
    }
}

extension ConfigureReportView{
    var unansweredQuestions: some View {
        HStack{
            VStack {

                Text("Top Category Skipped")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .bold()
                    .foregroundColor(.white)
                    .padding()


                Text("Locomotion")
                    .font(.custom("InriaSans-Regular", size: 35))
                    .foregroundColor(.gray)
                    .bold()
                    .padding(25)
                    .background(Color("ui-commentBackground"))
                    .cornerRadius(30)
                
                Text("Category Amount Skipped")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .bold()
                    .foregroundColor(.white)
                    .padding()

                Text("6/15")
                    .font(.custom("InriaSans-Regular", size: 35))
                    .foregroundColor(.white)
                    .bold()
                    .padding(25)
                    .padding(.horizontal, 30)
                    .background(Color.accentColor)
                    .cornerRadius(30)
            }

        }
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
    }
}
extension ConfigureReportView{
    var strength: some View{
        Group{
                    VStack {
                        VStack{
                            Text("Strongest Category:")
                                .font(.custom("InriaSans-Regular", size: 24))
                                .bold()
                                .foregroundColor(.black)
                                .padding()
        
                            Text("Grasping")
                                .font(.custom("InriaSans-Regular", size: 35))
                                .foregroundColor(.white)
                                .bold()
                                .padding(25)
                                .background(Color.forestGreen.opacity(0.75))
                                .cornerRadius(30)
                        }
        
                        Text("Answered Correctly:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .foregroundColor(.black)
                            .bold()
                            .padding()
        
                        Rectangle()
                            .fill(Color.black.opacity(0.1))
                            .frame(width: 190, height: 90).cornerRadius(30)
                            .overlay(
                                Text("8/12")
                                    .font(.custom("InriaSans-Regular", size: 35))
                                    .foregroundColor(.gray)
                                    .bold()
                                    .padding()
                            )
                    }
                    .padding()
                    .padding(.bottom)
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(30)
        
                }
            }
    }
extension ConfigureReportView{
    var patientProfile: some View{
            NavigationLink(destination:  BasicInfoView()) {
                HStack{
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 25, height: 25, alignment: .center)
                        .foregroundColor(.black)
                    Text("Basic Info")
                        .font(.custom("InriaSans-Regular", size: 20))
                        .bold()
                        .foregroundColor(.black)
                        .padding(.trailing, 5)
                    Image(systemName: "chevron.right")
                    
                }
                .frame(width: 180, height: 50, alignment: .center)
                    .background(Color(.gray).opacity(0.25))
                    .cornerRadius(30)
            }
        }
    }

#Preview {
    ConfigureReportView()
          .environmentObject(SessionViewModel())
}
