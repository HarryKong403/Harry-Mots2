//
//  ConfigureReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/3/23.
//
//


import SwiftUI
import Charts
import SwiftUICharts
import WebKit


struct ConfigureReportView: View {
    @StateObject var session: SessionModel

    @State var scoreValue: Float = 0.0


    @State private var barChartIsChecked = true
    @State private var scatterChartIsChecked = false
    @State private var pieChartIsChecked = true
    @State private var radarChartIsChecked = false
    @State private var allCategoriesIsChecked = false
    @State private var worseThreeIsChecked = false

    @State private var showCheckboxes = false

    @State private var totalScoreIsChecked = true
    @State private var strengthIsChecked = true
    
    @State private var isHoldingTotalScore = false
    @State private var isHoldingPieChart = false
    @State private var isHoldingWeaknessChart = false
    @State private var isHoldingBarChart = false
    @State private var isHoldingStrength = false


    @State private var isChecked = false

    let diagramTypes = ["Total Score", "Areas of Strength", "Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]

    var diagramStates: [String: Binding<Bool>] {
        [
            "Total Score": $totalScoreIsChecked,
            
            "Areas of Strength": $strengthIsChecked,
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


    var body: some View {

        ZStack {
            Color.gradientBackground.ignoresSafeArea()

            ScrollView(showsIndicators: false) {

                    VStack(spacing: 40) {
                        Text("Configure Report")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 48))
                            .padding(.top, 50)
                        Text("View your Patients Score and Customize your Final Report. Remove Any Chart by Holding it Down, Click the Plus Button to add it Back. ")
                            .font(.inriaBoldSubtitle)
                            .foregroundColor(Color.gray)
                            .multilineTextAlignment(.center)
                            .frame(width: 600)

                          

                        HStack(spacing: 20) {

                            if totalScoreIsChecked {
                                score

                            }
                            
                            if strengthIsChecked{
                                strength
                            }
                            
                        }

                        WeakestCategoriesView(session: session)

                        HStack{


                            if barChartIsChecked {
                                barChart

                            }
                            if pieChartIsChecked {
                                pieChart
                            }

                        }
                        HStack{

                            plusButton
                            if showCheckboxes { // Show the checkboxes only when the variable is true
                                diagrams
                            }
                            Spacer()
                            nextButton

                        }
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
    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]


    let chartData: [ChartAndGraphModel] = [
        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)

]

    var body: some View  {
        ZStack {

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
//                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.black)
                                .padding(.trailing, 10)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)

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
            .padding()
            .background(Color.white.opacity(0.7))
            .cornerRadius(20)

        }
    }
}

struct finalScore: View{
    @Binding var score: Float
    var body: some View{
        ZStack{
            Circle()
                .stroke(lineWidth: 20.0)
                .opacity(0.20)
                .foregroundColor(Color.white)
            VStack{
                Text("\(Int(score * 100))%") // convert float to int
                    .font(.inria)
            }

            Circle()
                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.forestGreen)
                .rotationEffect(Angle(degrees: 270))
                .animation(.easeInOut(duration: 2.0))

                     }

            }
        }
    


extension ConfigureReportView{
    var score: some View{
        Group{
            VStack{
                HStack{
                    Text("TOTAL SCORE")
                        .font(.custom("InriaSans-Regular", size: 25))
                        .bold()
                        .padding()

                    NavigationLink(destination: ReportView(session: session)) {
                        // lets them see the individual questions they got right or wrong
                        Text("More")
                            .font(.inriaSmall)
                            .foregroundColor(.gray)
                            .padding(7)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(11)
                    }
                }
                VStack{
                    finalScore(score: self.$scoreValue)
                        .frame(width: 160.0, height: 160.0)
                        .padding(20).onAppear(){
                            self.scoreValue = 0.79
                        }
                    HStack{
                        Rectangle()
                            .cornerRadius(5)
                            .opacity(0.50)
                            .foregroundColor(Color.forestGreen)
                            .frame(width: 20, height: 20)
                        Text("Correct:")
                            .padding()
                            .font(.inriaSmall)
                            .padding(.trailing, 10)
                        Text("\(Int(scoreValue * 100))/100")
                        // convert float to int for display
                            .font(.inriaSmall)
                    }
                    .padding(.bottom, -30)
                    HStack{
                        Rectangle()
                            .cornerRadius(5)
                            .opacity(0.20)
                            .foregroundColor(Color.white)
                            .frame(width: 20, height: 20)
                        Text("Incorrect:")
                            .padding()
                            .font(.inriaSmall)
                        Text("\(100 - Int(scoreValue * 100))/100")
                        // convert float to int for display
                            .font(.inriaSmall)
                    }

                }

                if scoreValue >= 0.8 {
                    Text("Pass") // Display "Pass" when score is 80% or higher
                        .font(.inriaBoldSubtitle)
                } else {
                    Text("Fail") // Display "Fail" when score is less than 80%
                        .font(.inriaBoldSubtitle)
                }
                
            }
            .padding()
            .background(Color("ui-commentBackground"))
            .cornerRadius(30)

            .gesture(
                LongPressGesture(minimumDuration: 0.5)
                    .onEnded{ _ in
                        isHoldingTotalScore.toggle()
                    }

            )

            if isHoldingTotalScore{
                VStack{
                    Button(action: {
                        totalScoreIsChecked = false
                        isHoldingTotalScore = false
                    }){
                        Image(systemName: "xmark")
                            .foregroundColor(.red)
                            .bold()
                            .padding()
                            .background(Color.white.opacity(0.5))
                            .cornerRadius(30)
                    }
                    Button(action: {
                        totalScoreIsChecked = true
                        isHoldingTotalScore = false
                    }){
                        Image(systemName: "checkmark")
                            .foregroundColor(.green)
                            .bold()
                            .padding()
                            .background(Color.white.opacity(0.5))
                            .cornerRadius(30)
                    }
                }
            }
        }
    }
}



extension ConfigureReportView{
    var strength: some View {
        Group{
            VStack {
                VStack{
                    Text("Strongest Category:")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                    
                    Text("Grasping")
                        .font(.custom("InriaSans-Regular", size: 35))
                        .foregroundColor(.white)
                        .bold()
                        .padding(25)
                        .background(Color.accentColor)
                        .cornerRadius(30)
                }
                
                Text("Answered Correctly:")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .foregroundColor(.white)
                    .bold()
                    .padding()
                
                Rectangle()
                    .fill(Color("ui-commentBackground"))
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
            .background(Color.black.opacity(0.3))
            .cornerRadius(30)
            
            .gesture(
                LongPressGesture(minimumDuration: 0.5)
                    .onEnded{ _ in
                        isHoldingStrength.toggle()
                    }

            )

            if isHoldingStrength{
                VStack{
                    Button(action: {
                        strengthIsChecked = false
                        isHoldingStrength = false
                    }){
                        Image(systemName: "xmark")
                            .foregroundColor(.red)
                            .bold()
                            .padding()
                            .background(Color.white.opacity(0.5))
                            .cornerRadius(30)
                    }
                    Button(action: {
                        strengthIsChecked = true
                        isHoldingStrength = false
                    }){
                        Image(systemName: "checkmark")
                            .foregroundColor(.green)
                            .bold()
                            .padding()
                            .background(Color.white.opacity(0.5))
                            .cornerRadius(30)
                    }
                }
            }
            
        }
    }

        }

extension ConfigureReportView {
    var diagrams: some View {
        VStack {
            VStack {
                ForEach(diagramTypes, id: \.self) { diagram in
                    if let isChecked = diagramStates[diagram] {
                        HStack{
                            CheckBoxViewModel(isChecked: isChecked)
                            Text(diagram)
                                .font(.custom("InriaSans-Regular", size: 22))
                                .onTapGesture {
                                    isChecked.wrappedValue.toggle()
                                }
                        }
                    }
                }
            }

            VStack {
                Spacer()
                if showCheckboxes { // Show the checkboxes only when the variable is true
                    VStack{
                        HStack{
                            CheckBoxViewModel(isChecked: $worseThreeIsChecked)
                            Text("Weakest Categories")
                                .font(.custom("InriaSans-Regular", size: 22))
                        }
                        HStack{
                            CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
                            Text("All Categories")
                                .font(.custom("InriaSans-Regular", size: 22))
                                .padding(.trailing)
                        }
                    }
                }
                Spacer()
            }
        }
        .padding()
        .background(Color.white.opacity(0.8))
        .cornerRadius(20)
    }
}


extension ConfigureReportView{
    var barChart: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.black.opacity(0.08))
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
                .gesture(
                    LongPressGesture(minimumDuration: 0.5)
                        .onEnded{ _ in
                            isHoldingBarChart.toggle()
                        }

                )

                if isHoldingBarChart{
                    VStack{
                        Button(action: {
                            barChartIsChecked = false
                            isHoldingBarChart = false
                        }){
                            Image(systemName: "xmark")
                                .foregroundColor(.red)
                                .bold()
                                .padding()
                                .background(Color.white.opacity(0.5))
                                .cornerRadius(30)
                        }
                        Button(action: {
                            barChartIsChecked = true
                            isHoldingBarChart = false
                        }){
                            Image(systemName: "checkmark")
                                .foregroundColor(.green)
                                .bold()
                                .padding()
                                .background(Color.white.opacity(0.5))
                                .cornerRadius(30)
                        }
                    }
                    .padding(.trailing,10)
                    .padding(.leading, -25)
                }

        }
    }
}

extension ConfigureReportView{
    var pieChart: some View {
        HStack {
            PieChartView(data: [49, 67, 40, 70, 35, 19, 92], title: "Pie Chart")
                .gesture(
                    LongPressGesture(minimumDuration: 0.5)
                        .onEnded{ _ in
                            isHoldingPieChart.toggle()
                        }

                )
                // trash and keep button

                if isHoldingPieChart{
                    VStack{
                        Button(action: {
                            pieChartIsChecked = false
                            isHoldingPieChart = false
                        }){
                            Image(systemName: "xmark")
                                .foregroundColor(.red)
                                .bold()
                                .padding()
                                .background(Color.white.opacity(0.5))
                                .cornerRadius(30)
                        }
                        Button(action: {
                            pieChartIsChecked = true
                            isHoldingPieChart = false
                        }){
                            Image(systemName: "checkmark")
                                .foregroundColor(.green)
                                .bold()
                                .padding()
                                .background(Color.white.opacity(0.5))
                                .cornerRadius(30)
                        }
                    }
                    .padding(.trailing, 20)
                }
            }

    }
}


extension ConfigureReportView {
    var plusButton: some View {
        HStack {
            Button(action: {
                showCheckboxes.toggle() // Toggle the state variable
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.inriaBold)
                    .foregroundColor(.accentColor)
                    .padding()
            }
        }
    }
}


extension ConfigureReportView {
    var nextButton: some View {
        HStack {
            NavigationLink(destination: ReportMenuView(session: session)) {
                // Next button to navigate to the ScreeningReportView
                HStack {
                    Text("Next")
                        .font(.custom("InriaSans-Regular", size: 25))
                        .foregroundColor(.white)

                    Image(systemName: "chevron.right")
                        .font(.custom("InriaSans-Regular", size: 25))
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color.lightGray)
                .cornerRadius(20)
                .padding()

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
    
    
//}import SwiftUI
//import Charts
//import SwiftUICharts
//import WebKit
//
//
//struct ConfigureReportView: View {
//    @StateObject var session: SessionModel
//
//    @State var scoreValue: Float = 0.0
//
//
//    @State private var barChartIsChecked = true
//    @State private var scatterChartIsChecked = false
//    @State private var pieChartIsChecked = true
//    @State private var radarChartIsChecked = false
//    @State private var allCategoriesIsChecked = false
//    @State private var worseThreeIsChecked = false
//
//    @State private var showCheckboxes = false
//
//    @State private var totalScoreIsChecked = true
//
//    @State private var isHoldingTotalScore = false
//    @State private var isHoldingPieChart = false
//    @State private var isHoldingWeaknessChart = false
//    @State private var isHoldingBarChart = false
//
//
//
//
//    let diagramTypes = ["Total Score", "Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
//
//    var diagramStates: [String: Binding<Bool>] {
//        [
//            "Total Score": $totalScoreIsChecked,
//            "Bar Chart": $barChartIsChecked,
//            "Scatter Chart": $scatterChartIsChecked,
//            "Pie Chart": $pieChartIsChecked,
//            "Radar Chart": $radarChartIsChecked
//
//        ]
//    }
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
//        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
//        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
//        .init(category: "Movement", categoryPercentage: 70, color: .purple),
//        .init(category: "Grasping", categoryPercentage: 35, color: .red),
//        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
//        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
//    ]
//
//
//    var body: some View {
//
//        ZStack {
//            Color.gradientBackground.ignoresSafeArea()
//
//            ScrollView(showsIndicators: false) {
//
//                    VStack(spacing: 40) {
//                        Text("Configure Report")
//                            .bold()
//                            .font(.custom("InriaSans-Regular", size: 48))
//                            .padding(.top, 50)
//                        Text("View your Patients Score and Select which Charts to include in the Final Report")
//                            .font(.inriaBoldSubtitle)
//                            .foregroundColor(Color.gray)
//                            .multilineTextAlignment(.center)
//                            .frame(width: 600)
//
//                            //diagrams
//
//                        HStack(spacing: 20) {
//
//                            if totalScoreIsChecked {
//                                score
//
//                            }
//
//
//
//                          //  QuestionsNotAnswered()
//
//                        }
//
//                        WeakestCategoriesView(session: session)
//
//
//
//
//
//                        HStack{
//
//
//                            if barChartIsChecked {
//                                barChart
//
//                            }
//                            if pieChartIsChecked {
//                                pieChart
//                            }
//
//                        }
//                        HStack{
//
//                            plusButton
//                            if showCheckboxes { // Show the checkboxes only when the variable is true
//                                diagrams
//                            }
//                            Spacer()
//                            nextButton
//
//                        }
//                    }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
//                }
//
//        }
//    }
//}
//
//struct WeakestCategoriesView: View {
//    @StateObject var session: SessionModel
//
//    @State var selectedTimeRange: String = "Past 3 months"
//    @State var selectedCategory: String = "Weakest Category"
//    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
//    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]
//
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
//        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
//        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)
//
//]
//
//    var body: some View  {
//        ZStack {
//
//            VStack {
//                HStack {
//                    Menu {
//                        Picker("Weakest Categories", selection: $selectedCategory) {
//                            ForEach(weakestCategories, id: \.self) {
//                                Text("\($0)")
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            Text(selectedCategory)
//                                .bold()
//                                .font(.custom("InriaSans-Bold", size: 18))
//                                .foregroundColor(.black)
//                                .padding()
////                            Spacer()
//                            Image(systemName: "chevron.down")
//                                .foregroundColor(.black)
//                                .padding(.trailing, 10)
//                        }
//                        .frame(width:280, height: 60)
//                        .background(Color.white).cornerRadius(10)
//
//                    }
//
////                    Spacer().frame(width: 85)
////                        OptOutButtonViewModel(isChecked: $session.report.weakestCategoriesIsOptedOut)
////
//                                 }
//                Picker("Time range", selection: $selectedTimeRange) {
//                    ForEach(timeRange, id: \.self) {
//                        Text("\($0)")
//                    }
//                }.pickerStyle(.segmented).cornerRadius(10)
//                    .colorMultiply(.orange)
//                    .frame(width: 700)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(
//                            data.categoryPercentage < 30 ? Color.orange :
//                                data.categoryPercentage < 80  ? Color.blue : Color.green
//                        ).cornerRadius(10)
//                        RuleMark(y: .value("Needs to improve", 25))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.red)
//                            .annotation(alignment: .trailing) {
//                                Text("Needs to improve")                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                        RuleMark(y: .value("Needs to improve", 50))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.blue)
//                            .annotation(alignment: .trailing) {
//                                Text("Good")                                    .font(.custom("InriaSans-Bold", size: 14))
//
//                            }
//                        RuleMark(y: .value("Needs to improve", 80))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.green)
//                            .annotation(alignment: .trailing) {
//                                Text("Excellent")
//                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//
//                    }
//
//                }.frame(width: 700, height: 300)
//
//            }
//            .padding()
//            .background(Color.white.opacity(0.7))
//            .cornerRadius(20)
//
//        }
//    }
//}
//
////
////struct QuestionsNotAnswered: View {
////
////    var body: some View {
//////        Rectangle()
//////            .fill(Color("ui-commentBackground"))
//////            .frame(width: 407, height: 350).cornerRadius(24)
//////            .overlay(
////                VStack {
////                    Text("Skipped Questions")
////                        .font(.custom("InriaSans-Regular", size: 24))
////                        .bold()
////                        .foregroundColor(.white)
////                        .padding()
////                    Rectangle()
////                        .fill(Color("ui-commentBackground"))
////                        .frame(width: 225, height: 90).cornerRadius(30)
////                        .overlay(
////                            Text("14/100")
////                                .font(.custom("InriaSans-Regular", size: 35))
////                                .foregroundColor(.gray)
////                                .bold()
////                        )
////                    Text("Unresponsive")
////                        .font(.custom("InriaSans-Regular", size: 24))
////                        .foregroundColor(.white)
////                        .bold()
////                        .padding()
////
////                    Rectangle()
////                        .fill(Color.accentColor)
////                        .frame(width: 225, height: 90).cornerRadius(30)
////                        .overlay(
////                            Text("10/100")
////                                .font(.custom("InriaSans-Regular", size: 35))
////                                .foregroundColor(.white)
////                                .bold()
////                        )
////    }
////                                .padding()
////                                .background(Color.black.opacity(0.3))
////                                .cornerRadius(30)
////
////
////}
////                            }
//
//struct finalScore: View{
//    @Binding var score: Float
//    var body: some View{
//        ZStack{
//            Circle()
//                .stroke(lineWidth: 20.0)
//                .opacity(0.20)
//                .foregroundColor(Color.white)
//            VStack{
//                Text("\(Int(score * 100))%") // convert float to int
//                    .font(.inria)
//            }
//
//            Circle()
//                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
//                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
//                .foregroundColor(Color.forestGreen)
//                .rotationEffect(Angle(degrees: 270))
//                .animation(.easeInOut(duration: 2.0))
//
////            if score >= 0.8 {
////                            Text("Pass") // Display "Pass" when score is 80% or higher
////                                .font(.inriaBoldSubtitle)
////                                .foregroundColor(.green)
////                        } else {
////                            Text("Fail") // Display "Fail" when score is less than 80%
////                                .font(.inriaBoldSubtitle)
////                                .foregroundColor(.red)
////                        }
//
//            }
//        }
//    }
//
//
//extension ConfigureReportView{
//    var score: some View{
//        Group{
//            VStack{
//                HStack{
//                    Text("TOTAL SCORE")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .bold()
//                        .padding()
//
//                    NavigationLink(destination: ReportView(session: session)) {
//                        // lets them see the individual questions they got right or wrong
//                        Text("More")
//                            .font(.inriaSmall)
//                            .foregroundColor(.gray)
//                            .padding(7)
//                            .background(Color.gray.opacity(0.2))
//                            .cornerRadius(11)
//                    }
//                }
//                VStack{
//                    finalScore(score: self.$scoreValue)
//                        .frame(width: 160.0, height: 160.0)
//                        .padding(20).onAppear(){
//                            self.scoreValue = 0.79
//                        }
//                    HStack{
//                        Rectangle()
//                            .cornerRadius(5)
//                            .opacity(0.50)
//                            .foregroundColor(Color.forestGreen)
//                            .frame(width: 20, height: 20)
//                        Text("Correct:")
//                            .padding()
//                            .font(.inriaSmall)
//                            .padding(.trailing, 10)
//                        Text("\(Int(scoreValue * 100))/100")
//                        // convert float to int for display
//                            .font(.inriaSmall)
//                    }
//                    .padding(.bottom, -30)
//                    HStack{
//                        Rectangle()
//                            .cornerRadius(5)
//                            .opacity(0.20)
//                            .foregroundColor(Color.white)
//                            .frame(width: 20, height: 20)
//                        Text("Incorrect:")
//                            .padding()
//                            .font(.inriaSmall)
//                        Text("\(100 - Int(scoreValue * 100))/100")
//                        // convert float to int for display
//                            .font(.inriaSmall)
//                    }
//
//                }
//
//                if scoreValue >= 0.8 {
//                    Text("Pass") // Display "Pass" when score is 80% or higher
//                        .font(.inriaBoldSubtitle)
//                } else {
//                    Text("Fail") // Display "Fail" when score is less than 80%
//                        .font(.inriaBoldSubtitle)
//                }
//
//                //            Text("FAILED")
//                //                .font(.inriaBoldSubtitle)
//
//            }
//            .padding()
//            .background(Color("ui-commentBackground"))
//            .cornerRadius(30)
//
//            .gesture(
//                LongPressGesture(minimumDuration: 0.5)
//                    .onEnded{ _ in
//                        isHoldingTotalScore.toggle()
//                    }
//
//            )
//
//            if isHoldingTotalScore{
//                VStack{
//                    Button(action: {
//                        totalScoreIsChecked = false
//                        isHoldingTotalScore = false
//                    }){
//                        Image(systemName: "xmark")
//                            .foregroundColor(.red)
//                            .bold()
//                            .padding()
//                            .background(Color.white.opacity(0.5))
//                            .cornerRadius(30)
//                    }
//                    Button(action: {
//                        totalScoreIsChecked = true
//                        isHoldingTotalScore = false
//                    }){
//                        Image(systemName: "checkmark")
//                            .foregroundColor(.green)
//                            .bold()
//                            .padding()
//                            .background(Color.white.opacity(0.5))
//                            .cornerRadius(30)
//                    }
//                }
//            }
//        }
//    }
//}
//
////
////extension ConfigureReportView {
////    var diagrams: some View {
////        VStack {
//////
////            HStack {
////                ForEach(diagramTypes, id: \.self) { diagram in
////                    if let isChecked = diagramStates[diagram] {
////                      CheckBoxViewModel(isChecked: isChecked)
////
////                        Text(diagram)
////                            .font(.custom("InriaSans-Regular", size: 22))
////                            .padding(.trailing)
////                            .onTapGesture {
////                                isChecked.wrappedValue.toggle()
////                            }
////                    }
////                }
////            }
////
////
////            HStack {
////                Spacer()
////              CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
////                Text("All")
////                    .font(.custom("InriaSans-Regular", size: 22))
////                    .padding(.trailing)
////              CheckBoxViewModel(isChecked: $worseThreeIsChecked)
////                Text("Weakest Categories")
////                    .font(.custom("InriaSans-Regular", size: 22))
////
////                Spacer()
////            }
////
////        }
////        .padding(.leading, 20)
////    }
////}
//
//extension ConfigureReportView {
//    var diagrams: some View {
//        VStack {
//            VStack {
//                ForEach(diagramTypes, id: \.self) { diagram in
//                    if let isChecked = diagramStates[diagram] {
//                        HStack{
//                            CheckBoxViewModel(isChecked: isChecked)
//                            Text(diagram)
//                                .font(.custom("InriaSans-Regular", size: 22))
//                                .onTapGesture {
//                                    isChecked.wrappedValue.toggle()
//                                }
//                        }
//                    }
//                }
//            }
//
//            VStack {
//                Spacer()
//                if showCheckboxes { // Show the checkboxes only when the variable is true
//                    VStack{
//                        HStack{
//                            CheckBoxViewModel(isChecked: $worseThreeIsChecked)
//                            Text("Weakest Categories")
//                                .font(.custom("InriaSans-Regular", size: 22))
//                        }
//                        HStack{
//                            CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
//                            Text("All Categories")
//                                .font(.custom("InriaSans-Regular", size: 22))
//                                .padding(.trailing)
//                        }
//                    }
//                }
//                Spacer()
//            }
//        }
//        .padding()
//        .background(Color.white.opacity(0.8))
//        .cornerRadius(20)
//    }
//}
//
//
//extension ConfigureReportView{
//    var barChart: some View {
//        HStack {
//            ZStack {
//                RoundedRectangle(cornerRadius: 24)
//                    .fill(Color.black.opacity(0.08))
//                    .frame(width: 407, height: 350)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(by: .value("Category", data.category))
//                    }
//                }.frame(width: 330, height: 300)
//
//                 .chartXAxis{}
//
//            }.padding(.horizontal, 25)
//                .gesture(
//                    LongPressGesture(minimumDuration: 0.5)
//                        .onEnded{ _ in
//                            isHoldingBarChart.toggle()
//                        }
//
//                )
//
//                if isHoldingTotalScore{
//                    VStack{
//                        Button(action: {
//                            barChartIsChecked = false
//                            isHoldingBarChart = false
//                        }){
//                            Image(systemName: "xmark")
//                                .foregroundColor(.red)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                        Button(action: {
//                            barChartIsChecked = true
//                            isHoldingBarChart = false
//                        }){
//                            Image(systemName: "checkmark")
//                                .foregroundColor(.green)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                    }
//                    .padding(.trailing)
//                }
//
//        }
//    }
//}
//
//extension ConfigureReportView{
//    var pieChart: some View {
//        HStack {
//            PieChartView(data: [49, 67, 40, 70, 35, 19, 92], title: "Pie Chart")
//                .gesture(
//                    LongPressGesture(minimumDuration: 0.5)
//                        .onEnded{ _ in
//                            isHoldingTotalScore.toggle()
//                        }
//
//                )
//                // trash and keep button
//
//                if isHoldingTotalScore{
//                    VStack{
//                        Button(action: {
//                            pieChartIsChecked = false
//                            isHoldingPieChart = false
//                        }){
//                            Image(systemName: "xmark")
//                                .foregroundColor(.red)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                        Button(action: {
//                            pieChartIsChecked = true
//                            isHoldingPieChart = false
//                        }){
//                            Image(systemName: "checkmark")
//                                .foregroundColor(.green)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                    }
//                }
//            }
//
//    }
//}
//
//
//extension ConfigureReportView {
//    var plusButton: some View {
//        HStack {
//            Button(action: {
//                showCheckboxes.toggle() // Toggle the state variable
//            }) {
//                Image(systemName: "plus.circle.fill")
//                    .font(.inriaBold)
//                    .foregroundColor(.accentColor)
//                    .padding()
//            }
//        }
//    }
//}
//
//
//extension ConfigureReportView {
//    var nextButton: some View {
//        HStack {
//            NavigationLink(destination: ReportMenuView(session: session)) {
//                // Next button to navigate to the ScreeningReportView
//                HStack {
//                    Text("Next")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//
//                    Image(systemName: "chevron.right")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                }
//                .padding()
//                .background(Color.lightGray)
//                .cornerRadius(20)
//                .padding()
//
//            }
//        }
//    }
//}
//
//
//struct ConfigureReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = SessionModel()
//        sesion.loadData(bundleName: "modular")
//        return ConfigureReportView(session: sesion)
//    }
//}

//
//import SwiftUI
//import Charts
//import SwiftUICharts
//import WebKit
//
//
//struct ConfigureReportView: View {
//    @StateObject var session: SessionModel
//
//    @State var scoreValue: Float = 0.0
//
//
//    @State private var barChartIsChecked = true
//    @State private var scatterChartIsChecked = false
//    @State private var pieChartIsChecked = true
//    @State private var radarChartIsChecked = false
//    @State private var allCategoriesIsChecked = false
//    @State private var worseThreeIsChecked = false
//
//    @State private var showCheckboxes = false
//
//    @State private var totalScoreIsChecked = true
//
//    @State private var isHoldingTotalScore = false
//    @State private var isHoldingPieChart = false
//    @State private var isHoldingWeaknessChart = false
//    @State private var isHoldingBarChart = false
//
//
//
//
//    let diagramTypes = ["Total Score", "Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
//
//    var diagramStates: [String: Binding<Bool>] {
//        [
//            "Total Score": $totalScoreIsChecked,
//            "Bar Chart": $barChartIsChecked,
//            "Scatter Chart": $scatterChartIsChecked,
//            "Pie Chart": $pieChartIsChecked,
//            "Radar Chart": $radarChartIsChecked
//
//        ]
//    }
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
//        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
//        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
//        .init(category: "Movement", categoryPercentage: 70, color: .purple),
//        .init(category: "Grasping", categoryPercentage: 35, color: .red),
//        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
//        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
//    ]
//
//
//    var body: some View {
//
//        ZStack {
//            Color.gradientBackground.ignoresSafeArea()
//
//            ScrollView(showsIndicators: false) {
//
//                    VStack(spacing: 40) {
//                        Text("Configure Report")
//                            .bold()
//                            .font(.custom("InriaSans-Regular", size: 48))
//                            .padding(.top, 50)
//                        Text("View your Patients Score and Select which Charts to include in the Final Report")
//                            .font(.inriaBoldSubtitle)
//                            .foregroundColor(Color.gray)
//                            .multilineTextAlignment(.center)
//                            .frame(width: 600)
//
//                            //diagrams
//
//                        HStack(spacing: 20) {
//
//                            if totalScoreIsChecked {
//                                score
//
//                            }
//
//
//
//                          //  QuestionsNotAnswered()
//
//                        }
//
//                        WeakestCategoriesView(session: session)
//
//
//
//
//
//                        HStack{
//
//
//                            if barChartIsChecked {
//                                barChart
//
//                            }
//                            if pieChartIsChecked {
//                                pieChart
//                            }
//
//                        }
//                        HStack{
//
//                            plusButton
//                            if showCheckboxes { // Show the checkboxes only when the variable is true
//                                diagrams
//                            }
//                            Spacer()
//                            nextButton
//
//                        }
//                    }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
//                }
//
//        }
//    }
//}
//
//struct WeakestCategoriesView: View {
//    @StateObject var session: SessionModel
//
//    @State var selectedTimeRange: String = "Past 3 months"
//    @State var selectedCategory: String = "Weakest Category"
//    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
//    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]
//
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
//        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
//        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)
//
//]
//
//    var body: some View  {
//        ZStack {
//
//            VStack {
//                HStack {
//                    Menu {
//                        Picker("Weakest Categories", selection: $selectedCategory) {
//                            ForEach(weakestCategories, id: \.self) {
//                                Text("\($0)")
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            Text(selectedCategory)
//                                .bold()
//                                .font(.custom("InriaSans-Bold", size: 18))
//                                .foregroundColor(.black)
//                                .padding()
////                            Spacer()
//                            Image(systemName: "chevron.down")
//                                .foregroundColor(.black)
//                                .padding(.trailing, 10)
//                        }
//                        .frame(width:280, height: 60)
//                        .background(Color.white).cornerRadius(10)
//
//                    }
//
////                    Spacer().frame(width: 85)
////                        OptOutButtonViewModel(isChecked: $session.report.weakestCategoriesIsOptedOut)
////
//                                 }
//                Picker("Time range", selection: $selectedTimeRange) {
//                    ForEach(timeRange, id: \.self) {
//                        Text("\($0)")
//                    }
//                }.pickerStyle(.segmented).cornerRadius(10)
//                    .colorMultiply(.orange)
//                    .frame(width: 700)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(
//                            data.categoryPercentage < 30 ? Color.orange :
//                                data.categoryPercentage < 80  ? Color.blue : Color.green
//                        ).cornerRadius(10)
//                        RuleMark(y: .value("Needs to improve", 25))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.red)
//                            .annotation(alignment: .trailing) {
//                                Text("Needs to improve")                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                        RuleMark(y: .value("Needs to improve", 50))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.blue)
//                            .annotation(alignment: .trailing) {
//                                Text("Good")                                    .font(.custom("InriaSans-Bold", size: 14))
//
//                            }
//                        RuleMark(y: .value("Needs to improve", 80))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.green)
//                            .annotation(alignment: .trailing) {
//                                Text("Excellent")
//                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//
//                    }
//
//                }.frame(width: 700, height: 300)
//
//            }
//            .padding()
//            .background(Color.white.opacity(0.7))
//            .cornerRadius(20)
//
//        }
//    }
//}
//
////
////struct QuestionsNotAnswered: View {
////
////    var body: some View {
//////        Rectangle()
//////            .fill(Color("ui-commentBackground"))
//////            .frame(width: 407, height: 350).cornerRadius(24)
//////            .overlay(
////                VStack {
////                    Text("Skipped Questions")
////                        .font(.custom("InriaSans-Regular", size: 24))
////                        .bold()
////                        .foregroundColor(.white)
////                        .padding()
////                    Rectangle()
////                        .fill(Color("ui-commentBackground"))
////                        .frame(width: 225, height: 90).cornerRadius(30)
////                        .overlay(
////                            Text("14/100")
////                                .font(.custom("InriaSans-Regular", size: 35))
////                                .foregroundColor(.gray)
////                                .bold()
////                        )
////                    Text("Unresponsive")
////                        .font(.custom("InriaSans-Regular", size: 24))
////                        .foregroundColor(.white)
////                        .bold()
////                        .padding()
////
////                    Rectangle()
////                        .fill(Color.accentColor)
////                        .frame(width: 225, height: 90).cornerRadius(30)
////                        .overlay(
////                            Text("10/100")
////                                .font(.custom("InriaSans-Regular", size: 35))
////                                .foregroundColor(.white)
////                                .bold()
////                        )
////    }
////                                .padding()
////                                .background(Color.black.opacity(0.3))
////                                .cornerRadius(30)
////
////
////}
////                            }
//
//struct finalScore: View{
//    @Binding var score: Float
//    var body: some View{
//        ZStack{
//            Circle()
//                .stroke(lineWidth: 20.0)
//                .opacity(0.20)
//                .foregroundColor(Color.white)
//            VStack{
//                Text("\(Int(score * 100))%") // convert float to int
//                    .font(.inria)
//            }
//
//            Circle()
//                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
//                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
//                .foregroundColor(Color.forestGreen)
//                .rotationEffect(Angle(degrees: 270))
//                .animation(.easeInOut(duration: 2.0))
//
////            if score >= 0.8 {
////                            Text("Pass") // Display "Pass" when score is 80% or higher
////                                .font(.inriaBoldSubtitle)
////                                .foregroundColor(.green)
////                        } else {
////                            Text("Fail") // Display "Fail" when score is less than 80%
////                                .font(.inriaBoldSubtitle)
////                                .foregroundColor(.red)
////                        }
//
//            }
//        }
//    }
//
//
//extension ConfigureReportView{
//    var score: some View{
//        Group{
//            VStack{
//                HStack{
//                    Text("TOTAL SCORE")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .bold()
//                        .padding()
//
//                    NavigationLink(destination: ReportView(session: session)) {
//                        // lets them see the individual questions they got right or wrong
//                        Text("More")
//                            .font(.inriaSmall)
//                            .foregroundColor(.gray)
//                            .padding(7)
//                            .background(Color.gray.opacity(0.2))
//                            .cornerRadius(11)
//                    }
//                }
//                VStack{
//                    finalScore(score: self.$scoreValue)
//                        .frame(width: 160.0, height: 160.0)
//                        .padding(20).onAppear(){
//                            self.scoreValue = 0.79
//                        }
//                    HStack{
//                        Rectangle()
//                            .cornerRadius(5)
//                            .opacity(0.50)
//                            .foregroundColor(Color.forestGreen)
//                            .frame(width: 20, height: 20)
//                        Text("Correct:")
//                            .padding()
//                            .font(.inriaSmall)
//                            .padding(.trailing, 10)
//                        Text("\(Int(scoreValue * 100))/100")
//                        // convert float to int for display
//                            .font(.inriaSmall)
//                    }
//                    .padding(.bottom, -30)
//                    HStack{
//                        Rectangle()
//                            .cornerRadius(5)
//                            .opacity(0.20)
//                            .foregroundColor(Color.white)
//                            .frame(width: 20, height: 20)
//                        Text("Incorrect:")
//                            .padding()
//                            .font(.inriaSmall)
//                        Text("\(100 - Int(scoreValue * 100))/100")
//                        // convert float to int for display
//                            .font(.inriaSmall)
//                    }
//
//                }
//
//                if scoreValue >= 0.8 {
//                    Text("Pass") // Display "Pass" when score is 80% or higher
//                        .font(.inriaBoldSubtitle)
//                } else {
//                    Text("Fail") // Display "Fail" when score is less than 80%
//                        .font(.inriaBoldSubtitle)
//                }
//
//                //            Text("FAILED")
//                //                .font(.inriaBoldSubtitle)
//
//            }
//            .padding()
//            .background(Color("ui-commentBackground"))
//            .cornerRadius(30)
//
//            .gesture(
//                LongPressGesture(minimumDuration: 0.5)
//                    .onEnded{ _ in
//                        isHoldingTotalScore.toggle()
//                    }
//
//            )
//
//            if isHoldingTotalScore{
//                VStack{
//                    Button(action: {
//                        totalScoreIsChecked = false
//                        isHoldingTotalScore = false
//                    }){
//                        Image(systemName: "xmark")
//                            .foregroundColor(.red)
//                            .bold()
//                            .padding()
//                            .background(Color.white.opacity(0.5))
//                            .cornerRadius(30)
//                    }
//                    Button(action: {
//                        totalScoreIsChecked = true
//                        isHoldingTotalScore = false
//                    }){
//                        Image(systemName: "checkmark")
//                            .foregroundColor(.green)
//                            .bold()
//                            .padding()
//                            .background(Color.white.opacity(0.5))
//                            .cornerRadius(30)
//                    }
//                }
//            }
//        }
//    }
//}
//
////
////extension ConfigureReportView {
////    var diagrams: some View {
////        VStack {
//////
////            HStack {
////                ForEach(diagramTypes, id: \.self) { diagram in
////                    if let isChecked = diagramStates[diagram] {
////                      CheckBoxViewModel(isChecked: isChecked)
////
////                        Text(diagram)
////                            .font(.custom("InriaSans-Regular", size: 22))
////                            .padding(.trailing)
////                            .onTapGesture {
////                                isChecked.wrappedValue.toggle()
////                            }
////                    }
////                }
////            }
////
////
////            HStack {
////                Spacer()
////              CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
////                Text("All")
////                    .font(.custom("InriaSans-Regular", size: 22))
////                    .padding(.trailing)
////              CheckBoxViewModel(isChecked: $worseThreeIsChecked)
////                Text("Weakest Categories")
////                    .font(.custom("InriaSans-Regular", size: 22))
////
////                Spacer()
////            }
////
////        }
////        .padding(.leading, 20)
////    }
////}
//
//extension ConfigureReportView {
//    var diagrams: some View {
//        VStack {
//            VStack {
//                ForEach(diagramTypes, id: \.self) { diagram in
//                    if let isChecked = diagramStates[diagram] {
//                        HStack{
//                            CheckBoxViewModel(isChecked: isChecked)
//                            Text(diagram)
//                                .font(.custom("InriaSans-Regular", size: 22))
//                                .onTapGesture {
//                                    isChecked.wrappedValue.toggle()
//                                }
//                        }
//                    }
//                }
//            }
//
//            VStack {
//                Spacer()
//                if showCheckboxes { // Show the checkboxes only when the variable is true
//                    VStack{
//                        HStack{
//                            CheckBoxViewModel(isChecked: $worseThreeIsChecked)
//                            Text("Weakest Categories")
//                                .font(.custom("InriaSans-Regular", size: 22))
//                        }
//                        HStack{
//                            CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
//                            Text("All Categories")
//                                .font(.custom("InriaSans-Regular", size: 22))
//                                .padding(.trailing)
//                        }
//                    }
//                }
//                Spacer()
//            }
//        }
//        .padding()
//        .background(Color.white.opacity(0.8))
//        .cornerRadius(20)
//    }
//}
//
//
//extension ConfigureReportView{
//    var barChart: some View {
//        HStack {
//            ZStack {
//                RoundedRectangle(cornerRadius: 24)
//                    .fill(Color.black.opacity(0.08))
//                    .frame(width: 407, height: 350)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(by: .value("Category", data.category))
//                    }
//                }.frame(width: 330, height: 300)
//
//                 .chartXAxis{}
//
//            }.padding(.horizontal, 25)
//                .gesture(
//                    LongPressGesture(minimumDuration: 0.5)
//                        .onEnded{ _ in
//                            isHoldingBarChart.toggle()
//                        }
//
//                )
//
//                if isHoldingTotalScore{
//                    VStack{
//                        Button(action: {
//                            barChartIsChecked = false
//                            isHoldingBarChart = false
//                        }){
//                            Image(systemName: "xmark")
//                                .foregroundColor(.red)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                        Button(action: {
//                            barChartIsChecked = true
//                            isHoldingBarChart = false
//                        }){
//                            Image(systemName: "checkmark")
//                                .foregroundColor(.green)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                    }
//                    .padding(.trailing)
//                }
//
//        }
//    }
//}
//
//extension ConfigureReportView{
//    var pieChart: some View {
//        HStack {
//            PieChartView(data: [49, 67, 40, 70, 35, 19, 92], title: "Pie Chart")
//                .gesture(
//                    LongPressGesture(minimumDuration: 0.5)
//                        .onEnded{ _ in
//                            isHoldingTotalScore.toggle()
//                        }
//
//                )
//                // trash and keep button
//
//                if isHoldingTotalScore{
//                    VStack{
//                        Button(action: {
//                            pieChartIsChecked = false
//                            isHoldingPieChart = false
//                        }){
//                            Image(systemName: "xmark")
//                                .foregroundColor(.red)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                        Button(action: {
//                            pieChartIsChecked = true
//                            isHoldingPieChart = false
//                        }){
//                            Image(systemName: "checkmark")
//                                .foregroundColor(.green)
//                                .bold()
//                                .padding()
//                                .background(Color.white.opacity(0.5))
//                                .cornerRadius(30)
//                        }
//                    }
//                }
//            }
//
//    }
//}
//
//
//extension ConfigureReportView {
//    var plusButton: some View {
//        HStack {
//            Button(action: {
//                showCheckboxes.toggle() // Toggle the state variable
//            }) {
//                Image(systemName: "plus.circle.fill")
//                    .font(.inriaBold)
//                    .foregroundColor(.accentColor)
//                    .padding()
//            }
//        }
//    }
//}
//
//
//extension ConfigureReportView {
//    var nextButton: some View {
//        HStack {
//            NavigationLink(destination: ReportMenuView(session: session)) {
//                // Next button to navigate to the ScreeningReportView
//                HStack {
//                    Text("Next")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//
//                    Image(systemName: "chevron.right")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                }
//                .padding()
//                .background(Color.lightGray)
//                .cornerRadius(20)
//                .padding()
//
//            }
//        }
//    }
//}
//
//
//struct ConfigureReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = SessionModel()
//        sesion.loadData(bundleName: "modular")
//        return ConfigureReportView(session: sesion)
//    }
//}


//import SwiftUI
//import Charts
//import SwiftUICharts
//import WebKit
//
//
//struct ConfigureReportView: View {
//    @StateObject var session: SessionModel
//
//    @State var scoreValue: Float = 0.0
//
//
//    @State private var barChartIsChecked = true
//    @State private var scatterChartIsChecked = false
//    @State private var pieChartIsChecked = true
//    @State private var radarChartIsChecked = false
//    @State private var allCategoriesIsChecked = false
//    @State private var worseThreeIsChecked = false
//
//    //@State private var totalScoreIsChecked = true
//
//    let diagramTypes = ["Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
//
//    var diagramStates: [String: Binding<Bool>] {
//        [
//            "Bar Chart": $barChartIsChecked,
//            "Scatter Chart": $scatterChartIsChecked,
//            "Pie Chart": $pieChartIsChecked,
//            "Radar Chart": $radarChartIsChecked
//
//        ]
//    }
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
//        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
//        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
//        .init(category: "Movement", categoryPercentage: 70, color: .purple),
//        .init(category: "Grasping", categoryPercentage: 35, color: .red),
//        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
//        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
//    ]
//
//
//    var body: some View {
//
//
//        ZStack {
//            Color.gradientBackground.ignoresSafeArea()
//            ScrollView(showsIndicators: false) {
//                VStack(spacing: 40) {
//                    Text("Configure Report")
//                        .bold()
//                        .font(.custom("InriaSans-Regular", size: 48))
//                        .padding(.top, 50)
//                    Text("View your Patients Score and Select which Charts to include in the Final Report")
//                        .font(.inriaBoldSubtitle)
//                        .foregroundColor(Color.gray)
//                        .multilineTextAlignment(.center)
//                        .frame(width: 600)
//
//                    diagrams
//
//                    HStack(spacing: 40) {
//
//                    score
//                    QuestionsNotAnswered()
//
//                    }
//
//                   WeakestCategoriesView(session: session)
//
//
//
////                    diagrams
//
//                    HStack{
//
//
//                        if barChartIsChecked {
//                            barChart
//
//                        }
//                        if pieChartIsChecked {
//                            pieChart
//                        }
//
//                    }
//
//                    nextButton
//                }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
//            }
//        }
//    }
//}
//
//struct WeakestCategoriesView: View {
//    @StateObject var session: SessionModel
//
//    @State var selectedTimeRange: String = "Past 3 months"
//    @State var selectedCategory: String = "Weakest Category"
//    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
//    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]
//
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
//        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
//        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)
//
//
//]
//
//    var body: some View  {
//        ZStack {
//            RoundedRectangle(cornerRadius: 24)
//                .fill(Color.white.opacity(0.6))
//                .frame(width: 717, height: 450)
//            VStack {
//                HStack {
//                    Menu {
//                        Picker("Weakest Categories", selection: $selectedCategory) {
//                            ForEach(weakestCategories, id: \.self) {
//                                Text("\($0)")
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            Text(selectedCategory)
//                                .bold()
//                                .font(.custom("InriaSans-Bold", size: 18))
//                                .foregroundColor(.black)
//                                .padding()
//                            Spacer()
//                            Image(systemName: "chevron.down")
//                                .foregroundColor(.black)
//                                .padding(.trailing, 10)
//                        }
//                        .frame(width:280, height: 60)
//                        .background(Color.white).cornerRadius(10)
//                        .padding(.leading, 30)
//                    }.padding(.leading, 150)
//                    Spacer().frame(width: 85)
//                        OptOutButtonViewModel(isChecked: $session.report.weakestCategoriesIsOptedOut)
//
//                                 }
//                Picker("Time range", selection: $selectedTimeRange) {
//                    ForEach(timeRange, id: \.self) {
//                        Text("\($0)")
//                    }
//                }.pickerStyle(.segmented).cornerRadius(10)
//                    .colorMultiply(.orange)
//                    .frame(width: 700)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(
//                            data.categoryPercentage < 30 ? Color.orange :
//                                data.categoryPercentage < 80  ? Color.blue : Color.green
//                        ).cornerRadius(10)
//                        RuleMark(y: .value("Needs to improve", 25))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.red)
//                            .annotation(alignment: .trailing) {
//                                Text("Needs to improve")                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                        RuleMark(y: .value("Needs to improve", 50))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.blue)
//                            .annotation(alignment: .trailing) {
//                                Text("Good")                                    .font(.custom("InriaSans-Bold", size: 14))
//
//                            }
//                        RuleMark(y: .value("Needs to improve", 80))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.green)
//                            .annotation(alignment: .trailing) {
//                                Text("Excellent")
//                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                    }
//
//                }.frame(width: 700, height: 300)
//            }
//        }
//    }
//}
//
//struct QuestionsNotAnswered: View {
//
//    var body: some View {
////        Rectangle()
////            .fill(Color("ui-commentBackground"))
////            .frame(width: 407, height: 350).cornerRadius(24)
////            .overlay(
//                VStack {
//                    Text("Questions Not Answered")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .bold()
//                        //.padding(.top, -20)
//                        .padding()
//                    Rectangle()
//                        .fill(Color(red: 248/250, green: 129/250, blue: 20/250, opacity: 0.4))
//                        .frame(width: 225, height: 90).cornerRadius(30)
//                        .overlay(
//                            Text("14/100")
//                                .font(.custom("InriaSans-Regular", size: 35))
//                        )
//                    Text("Total Score")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .bold()
//                        .padding()
//
//                    Rectangle()
//                        .fill(Color(red: 52/250, green: 199/250, blue: 89/250, opacity: 0.4))
//                        .frame(width: 225, height: 90).cornerRadius(30)
//                        .overlay(
//                            Text("10/100")
//                                .font(.custom("InriaSans-Regular", size: 35))
//                        )
//    }
//                                .padding()
//                                .background(Color.white.opacity(0.3))
//                                .cornerRadius(30)
//
//
//}
//                            }
//
//struct finalScore: View{
//    @Binding var score: Float
//    var body: some View{
//        ZStack{
//            Circle()
//                .stroke(lineWidth: 20.0)
//                .opacity(0.20)
//                .foregroundColor(Color.white)
//            VStack{
//                Text("\(Int(score * 100))%") // convert float to int
//                    .font(.inria)
//            }
//
//            Circle()
//                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
//                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
//                .foregroundColor(Color.forestGreen)
//                .rotationEffect(Angle(degrees: 270))
//                .animation(.easeInOut(duration: 2.0))
//
//                  }
//
//            }
//        }
//    }
//
//
//extension ConfigureReportView{
//    var score: some View{
//        VStack{
//            HStack{
//                Text("TOTAL SCORE")
//                    .font(.custom("InriaSans-Regular", size: 25))
//                    .bold()
//                    .padding()
//
//                NavigationLink(destination: ReportView(session: session)) {
//                    // lets them see the individual questions they got right or wrong
//                    Text("More")
//                        .font(.inriaSmall)
//                        .foregroundColor(.gray)
//                        .padding(7)
//                        .background(Color.gray.opacity(0.2))
//                        .cornerRadius(11)
//                }
//            }
//           VStack{
//                finalScore(score: self.$scoreValue)
//                    .frame(width: 160.0, height: 160.0)
//                    .padding(20).onAppear(){
//                        self.scoreValue = 0.79
//                    }
//               HStack{
//                   Rectangle()
//                       .cornerRadius(5)
//                       .opacity(0.50)
//                       .foregroundColor(Color.forestGreen)
//                       .frame(width: 20, height: 20)
//                   Text("Correct:")
//                       .padding()
//                       .font(.inriaSmall)
//                       .padding(.trailing, 10)
//                   Text("\(Int(scoreValue * 100))/100")
//                   // convert float to int for display
//                       .font(.inriaSmall)
//               }
//               .padding(.bottom, -30)
//               HStack{
//                   Rectangle()
//                       .cornerRadius(5)
//                       .opacity(0.20)
//                       .foregroundColor(Color.white)
//                       .frame(width: 20, height: 20)
//                   Text("Incorrect:")
//                       .padding()
//                       .font(.inriaSmall)
//                   Text("\(100 - Int(scoreValue * 100))/100")
//                   // convert float to int for display
//                       .font(.inriaSmall)
//               }
//
//            }
//
//            if scoreValue >= 0.8 {
//                            Text("Pass") // Display "Pass" when score is 80% or higher
//                                .font(.inriaBoldSubtitle)
//                        } else {
//                            Text("Fail") // Display "Fail" when score is less than 80%
//                                .font(.inriaBoldSubtitle)
//                        }
//
////            Text("FAILED")
////                .font(.inriaBoldSubtitle)
//
//        }
//        .padding()
//        .background(Color("ui-commentBackground"))
//        .cornerRadius(30)
//    }
//}
//

//extension ConfigureReportView {
//    var nextButton: some View {
//        HStack {
//            Spacer().frame(maxWidth: 600)
//            NavigationLink(destination: ReportMenuView(session: session)) {
//                // Next button to navigate to the ScreeningReportView
//                HStack(spacing: 5) {
//                    Text("Next")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                        .padding(.bottom, 5)
//
//                    Image(systemName: "chevron.right")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                }.frame(width: 115, height: 53, alignment: .center)
//                    .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
//                    .padding(.top, 20)
//            }
//        }
//    }
//}
//
//
//extension ConfigureReportView {
//    var diagrams: some View {
//        VStack {

//            HStack {
//                ForEach(diagramTypes, id: \.self) { diagram in
//                    if let isChecked = diagramStates[diagram] {
//                      CheckBoxViewModel(isChecked: isChecked)
//
//                        Text(diagram)
//                            .font(.custom("InriaSans-Regular", size: 22))
//                            .padding(.trailing)
//                            .onTapGesture {
//                                isChecked.wrappedValue.toggle()
//                            }
//                    }
//                }
//            }
//
//
//            HStack {
//                Spacer()
//              CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
//                Text("All")
//                    .font(.custom("InriaSans-Regular", size: 22))
//                    .padding(.trailing)
//              CheckBoxViewModel(isChecked: $worseThreeIsChecked)
//                Text("Weakest Categories")
//                    .font(.custom("InriaSans-Regular", size: 22))
//
//                Spacer()
//            }
//
//        }
//        .padding(.leading, 20)
//    }
//}
//
//
//extension ConfigureReportView{
//    var barChart: some View {
//        HStack {
//            ZStack {
//                RoundedRectangle(cornerRadius: 24)
//                    .fill(Color.black.opacity(0.08))
//                    .frame(width: 407, height: 350)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(by: .value("Category", data.category))
//                    }
//                }.frame(width: 330, height: 300)
//
//                 .chartXAxis{}
//
//            }.padding(.horizontal, 25)
//
//
//        }
//    }
//}
//
//extension ConfigureReportView{
//    var pieChart: some View {
//        VStack {
//
//            PieChartView(data: [49, 67, 40, 70, 35, 19, 92], title: "Pie Chart")
//
//            }
//    }
//}
//struct ConfigureReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = SessionModel()
//        sesion.loadData(bundleName: "modular")
//        return ConfigureReportView(session: sesion)
//    }
//}

//import SwiftUI
//import Charts
//import SwiftUICharts
//import WebKit
//
//
//struct ConfigureReportView: View {
//    @StateObject var session: SessionModel
//
//    @State var scoreValue: Float = 0.0
//
//
//    @State private var barChartIsChecked = true
//    @State private var scatterChartIsChecked = false
//    @State private var pieChartIsChecked = true
//    @State private var radarChartIsChecked = false
//    @State private var allCategoriesIsChecked = false
//    @State private var worseThreeIsChecked = false
//
//    let diagramTypes = ["Bar Chart", "Scatter Chart", "Pie Chart", "Radar Chart"]
//
//    var diagramStates: [String: Binding<Bool>] {
//        [
//            "Bar Chart": $barChartIsChecked,
//            "Scatter Chart": $scatterChartIsChecked,
//            "Pie Chart": $pieChartIsChecked,
//            "Radar Chart": $radarChartIsChecked
//        ]
//    }
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
//        .init(category: "Stationary", categoryPercentage: 67, color: .green ),
//        .init(category: "Locomotion", categoryPercentage: 40, color: .orange ),
//        .init(category: "Movement", categoryPercentage: 70, color: .purple),
//        .init(category: "Grasping", categoryPercentage: 35, color: .red),
//        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
//        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
//    ]
//
//
//    var body: some View {
//
//
//        ZStack {
//            Color.gradientBackground.ignoresSafeArea()
//            ScrollView(showsIndicators: false) {
//                VStack(spacing: 40) {
//                    Text("Configure Report")
//                        .bold()
//                        .font(.custom("InriaSans-Regular", size: 48))
//                        .padding(.top, 50)
//                    Text("View your Patients Score and Select which Charts to include in the Final Report")
//                        .font(.inriaBoldSubtitle)
//                        .foregroundColor(Color.gray)
//                        .multilineTextAlignment(.center)
//                        .frame(width: 600)
//
//
//
//                    HStack(spacing: 40) {
//
//                    //TotalScore()
//                    score
//                    QuestionsNotAnswered()
//
//                    }
//
//                   WeakestCategoriesView(session: session)
//
//
//
//                    diagrams
//
//                    VStack{
//
//                        if barChartIsChecked {
//                            barChart
//                        }
//                    }.padding(.vertical)
//                    if pieChartIsChecked {
//                        pieChart
//                    }
//
//                    nextButton
//                }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
//            }
//        }
//    }
//}
//
//struct WeakestCategoriesView: View {
//    @StateObject var session: SessionModel
//
//    @State var selectedTimeRange: String = "Past 3 months"
//    @State var selectedCategory: String = "Weakest Category"
//    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
//    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]
//
//
//    let chartData: [ChartAndGraphModel] = [
//        .init(category: "Cat 1", categoryPercentage: 26, color: .green),
//        .init(category: "Cat 2", categoryPercentage: 66, color: .blue),
//        .init(category: "Cat 3", categoryPercentage: 89, color: .orange)
//
//
//]
//
//    var body: some View  {
//        ZStack {
//            RoundedRectangle(cornerRadius: 24)
//                .fill(Color.white.opacity(0.6))
//                .frame(width: 717, height: 450)
//            VStack {
//                HStack {
//                    Menu {
//                        Picker("Weakest Categories", selection: $selectedCategory) {
//                            ForEach(weakestCategories, id: \.self) {
//                                Text("\($0)")
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            Text(selectedCategory)
//                                .bold()
//                                .font(.custom("InriaSans-Bold", size: 18))
//                                .foregroundColor(.black)
//                                .padding()
//                            Spacer()
//                            Image(systemName: "chevron.down")
//                                .foregroundColor(.black)
//                                .padding(.trailing, 10)
//                        }
//                        .frame(width:280, height: 60)
//                        .background(Color.white).cornerRadius(10)
//                        .padding(.leading, 30)
//                    }.padding(.leading, 150)
//                    Spacer().frame(width: 85)
//                        OptOutButtonViewModel(isChecked: $session.report.weakestCategoriesIsOptedOut)
//
//                                 }.shadow(radius: 0)
//                Picker("Time range", selection: $selectedTimeRange) {
//                    ForEach(timeRange, id: \.self) {
//                        Text("\($0)")
//                    }
//                }.pickerStyle(.segmented).cornerRadius(10)
//                    .colorMultiply(.orange)
//                    .frame(width: 700)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(
//                            data.categoryPercentage < 30 ? Color.orange :
//                                data.categoryPercentage < 80  ? Color.blue : Color.green
//                        ).cornerRadius(10)
//                        RuleMark(y: .value("Needs to improve", 25))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.red)
//                            .annotation(alignment: .trailing) {
//                                Text("Needs to improve")                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                        RuleMark(y: .value("Needs to improve", 50))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.blue)
//                            .annotation(alignment: .trailing) {
//                                Text("Good")                                    .font(.custom("InriaSans-Bold", size: 14))
//
//                            }
//                        RuleMark(y: .value("Needs to improve", 80))
//                            .lineStyle(StrokeStyle(lineWidth: 0, dash: [10]))
//                            .foregroundStyle(Color.green)
//                            .annotation(alignment: .trailing) {
//                                Text("Excellent")
//                                    .font(.custom("InriaSans-Bold", size: 14))
//                            }
//                    }
//
//                }.frame(width: 700, height: 300)
//            }
//        }
//    }
//}
//
//struct QuestionsNotAnswered: View {
//
//    var body: some View {
////        Rectangle()
////            .fill(Color("ui-commentBackground"))
////            .frame(width: 407, height: 350).cornerRadius(24)
////            .overlay(
//                VStack {
//                    Text("Questions Not Answered")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .bold()
//                        //.padding(.top, -20)
//                        .padding()
//                    Rectangle()
//                        .fill(Color(red: 248/250, green: 129/250, blue: 20/250, opacity: 0.4))
//                        .frame(width: 225, height: 90).cornerRadius(30)
//                        .overlay(
//                            Text("14/100")
//                                .font(.custom("InriaSans-Regular", size: 35))
//                        )
//                    Text("Total Score")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .bold()
//                        .padding()
//
//                    Rectangle()
//                        .fill(Color(red: 52/250, green: 199/250, blue: 89/250, opacity: 0.4))
//                        .frame(width: 225, height: 90).cornerRadius(30)
//                        .overlay(
//                            Text("10/100")
//                                .font(.custom("InriaSans-Regular", size: 35))
//                        )
////                }
////            )
////        .shadow(radius: 5)
//    }
//                                .padding()
//                                .background(Color.white.opacity(0.3))
//                                .cornerRadius(30)
//
//
//}
//                            }
//
//struct finalScore: View{
//    @Binding var score: Float
//    var body: some View{
//        ZStack{
//            Circle()
//                .stroke(lineWidth: 20.0)
//                .opacity(0.20)
//                .foregroundColor(Color.white)
//            VStack{
//                Text("79%")
//                    .font(.inria)
//            }
//            Circle()
//                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
//                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
//                .foregroundColor(Color.forestGreen)
//                .rotationEffect(Angle(degrees: 270))
//                .animation(.easeInOut(duration: 2.0))
//        }
//    }
//
//
//}
//
//
//extension ConfigureReportView{
//    var score: some View{
//        VStack{
//            HStack{
//                Text("TOTAL SCORE")
//                    .font(.custom("InriaSans-Regular", size: 25))
//                    .bold()
//                    .padding()
//
//                NavigationLink(destination: ReportView(session: session)) {
//                    // lets them see the individual questions they got right or wrong
//                    Text("More")
//                        .font(.inriaSmall)
//                        .foregroundColor(.gray)
//                        .padding(7)
//                        .background(Color.gray.opacity(0.2))
//                        .cornerRadius(30)
//                }
//            }
//           VStack{
//                finalScore(score: self.$scoreValue)
//                    .frame(width: 160.0, height: 160.0)
//                    .padding(20).onAppear(){
//                        self.scoreValue = 0.79
//                    }
//               HStack{
//                   Rectangle()
//                       .cornerRadius(5)
//                       .opacity(0.50)
//                       .foregroundColor(Color.forestGreen)
//                       .frame(width: 20, height: 20)
//                   Text("Correct:")
//                       .padding()
//                       .font(.inriaSmall)
//                       .padding(.trailing, 10)
//                   Text("79/100")
//                       .font(.inriaSmall)
//               }
//               .padding(.bottom, -30)
//               HStack{
//                   Rectangle()
//                       .cornerRadius(5)
//                       .opacity(0.20)
//                       .foregroundColor(Color.white)
//                       .frame(width: 20, height: 20)
//                   Text("Incorrect:")
//                       .padding()
//                       .font(.inriaSmall)
//                   Text("21/100")
//                       .font(.inriaSmall)
//               }
//
//
//            }
//            Text("FAILED")
//                .font(.inriaBoldSubtitle)
//        }
//        .padding()
//        .background(Color("ui-commentBackground"))
//        .cornerRadius(30)
//    }
//}
//
//struct TotalScore: View {
//    @State var totalScore: Int = 79
//
//    var body: some View {
//        Rectangle()
//            .fill(.white)
//            .frame(width: 267, height: 350).cornerRadius(24)
//            .overlay(
//                VStack {
//                    Text("Total")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .padding(.top, -30)
//                    Circle()
//                        .fill(Color(red: 50/250, green: 166/250, blue: 249/250, opacity: 0.4))
//                        .frame(width: 150, height: 150)
//                        .overlay(
//                            Text("\(totalScore)%")
//                                .font(.custom("InriaSans-Regular", size: 40))
//                        )
//                    if totalScore >= 80  {
//                        Text("PASS")
//                            .font(.custom("InriaSans-Regular", size: 35))
//                            .foregroundColor(.green)
//                            .padding()
//                    } else {
//                        Text("FAIL")
//                            .font(.custom("InriaSans-Regular", size: 35))
//                            .foregroundColor(.red)
//                            .padding()
//                    }
//                }
//            )
//            .shadow(radius: 5)
//    }
//}
//
//
//extension ConfigureReportView {
//    var nextButton: some View {
//        HStack {
//            Spacer().frame(maxWidth: 600)
//            NavigationLink(destination: ReportMenuView(session: session)) {
//                // Next button to navigate to the ScreeningReportView
//                HStack(spacing: 5) {
//                    Text("Next")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                        .padding(.bottom, 5)
//
//                    Image(systemName: "chevron.right")
//                        .font(.custom("InriaSans-Regular", size: 25))
//                        .foregroundColor(.white)
//                }.frame(width: 115, height: 53, alignment: .center)
//                    .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
//                    .padding(.top, 20)
//            }
//        }
//    }
//}
//
//
//extension ConfigureReportView {
//    var diagrams: some View {
//        VStack {
////            Text("Diagrams: ")
////                .font(.custom("InriaSans-bold", size: 36))
////                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
////
//            HStack {
//                Text("Chart Types:")
//                    .font(.custom("InriaSans-Bold", size: 25))
//                    .padding(.trailing)
//                ForEach(diagramTypes, id: \.self) { diagram in
//                    if let isChecked = diagramStates[diagram] {
//                      CheckBoxViewModel(isChecked: isChecked)
//
//                        Text(diagram)
//                            .font(.custom("InriaSans-Regular", size: 22))
//                            .padding(.trailing)
//                            .onTapGesture {
//                                isChecked.wrappedValue.toggle()
//                            }
//                    }
//                }
//            }
//            .padding()
//            .background(Color.accentColor.opacity(0.5))
//            .cornerRadius(30)
//
//            HStack {
//                Text("Categories: ")
//                    .font(.custom("InriaSans-Bold", size: 28))
//                    .padding(.trailing)
//              CheckBoxViewModel(isChecked: $allCategoriesIsChecked)
//                Text("All")
//                    .font(.custom("InriaSans-Regular", size: 22))
//                    .padding(.trailing)
//              CheckBoxViewModel(isChecked: $worseThreeIsChecked)
//                Text("Weakest Categories")
//                    .font(.custom("InriaSans-Regular", size: 22))
//
//                Spacer()
//            }
//            .padding()
//            .background(Color.accentColor.opacity(0.5))
//            .cornerRadius(30)
//
//        }
//        .padding(.leading, 20)
//    }
//}
//
//
//extension ConfigureReportView{
//    var barChart: some View {
//        HStack {
//            ZStack {
//                RoundedRectangle(cornerRadius: 24)
//                    .fill(Color.black.opacity(0.08))
//                    .frame(width: 407, height: 350)
//                Chart {
//                    ForEach(chartData) { data in
//                        BarMark(
//                            x: .value("Score", data.category),
//                            y: .value("Category", data.categoryPercentage)
//                        ).foregroundStyle(by: .value("Category", data.category))
//                    }
//                }.frame(width: 330, height: 300)
//
//                 .chartXAxis{}
//
//            }.padding(.horizontal, 25)
//             .shadow(radius: 5)
//
//        }
//    }
//}
//
//extension ConfigureReportView{
//    var pieChart: some View {
//        VStack {
//
//            PieChartView(data: [49, 67, 40, 70, 35, 19, 92], title: "Pie Chart")
//
//            }
//    }
//}
//struct ConfigureReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = SessionModel()
//        sesion.loadData(bundleName: "modular")
//        return ConfigureReportView(session: sesion)
//    }
//}



//OG
//
//import SwiftUI
//
//struct ScreeningConfigureReportView: View {
//    @StateObject var session: ScreeningSession
//    @State var selectedTimeRange: String = "Past 3 months"
//
//    @State var total: Int = 79
//
//    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
//    var body: some View {
//        ZStack {
//            Color.gradientBackground.ignoresSafeArea()
//            VStack(spacing: 40) {
//                Text("Configure Report")
//                    .bold()
//                    .font(.custom("InriaSans-Regular", size: 48))
//
//                Rectangle()
//                    .fill(.white)
//                    .frame(width: 717, height: 440).cornerRadius(24)
//                    .overlay(
//                        VStack {
//                            Text("Worse 3 categories")
//                                .bold()
//                                .font(.custom("InriaSans-Regular", size: 35))
//                                .padding(.top, 20)
//                            Picker("Time range", selection: $selectedTimeRange) {
//                                ForEach(timeRange, id: \.self) {
//                                    Text("\($0)")
//
//                                }
//                            }.pickerStyle(.segmented).cornerRadius(10)
//                             .colorMultiply(.orange)
//                             .frame(width: 600)
//
//                            VStack(spacing: 50){
//                                HStack {
//                                    Rectangle()
//                                        .fill(.green)
//                                        .frame(width: 500, height: 1)
//                                    Text("Excellent")
//                                        .font(.custom("InriaSans-Regular", size: 18))
//                                        .frame(maxWidth: 71)
//                                }
//                                HStack {
//                                    Rectangle()
//                                        .fill(.blue)
//                                        .frame(width: 500, height: 1)
//                                    Text("Good")
//                                        .font(.custom("InriaSans-Regular", size: 18))
//                                        .frame(maxWidth: 71)
//                                }
//                                HStack {
//                                    Rectangle()
//                                        .fill(.red)
//                                        .frame(width: 500, height: 1)
//                                    Text("Needs to \nimprove")
//                                        .font(.custom("InriaSans-Regular", size: 18))
//                                        .frame(maxWidth: 71)
//                                }
//                            }.padding(.top, 30)
//                            .overlay{
//                                HStack(spacing: 70) {
//                                    VStack {
//                                        Text("46%")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                        Rectangle()
//                                            .fill(.blue)
//                                            .frame(width: 75, height: 150, alignment: .bottom)
//                                            .cornerRadius(10)
//                                        Text("Cat 1")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                    }
//                                    .padding(.bottom, 10)
//                                    VStack {
//                                        Text("25%")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                        Rectangle()
//                                            .fill(.orange)
//                                            .frame(width: 75, height: 90)
//                                            .cornerRadius(10)
//                                        Text("Cat 2")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                    }
//                                     .padding(.bottom, -50)
//                                    VStack {
//                                        Text("86%")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                        Rectangle()
//                                            .fill(.green)
//                                            .frame(width: 75, height: 190)
//                                            .cornerRadius(10)
//                                        Text("Cat 3")
//                                            .font(.custom("InriaSans-Regular", size: 20))
//                                    }.padding(.bottom, 50)
//                                }
//                                 .padding(.trailing, 70)
//                                 .padding(.top, 130)
//                                }
//                            Spacer()
//                        }
//                    )
//                HStack(spacing: 40) {
//                    Rectangle()
//                        .fill(.white)
//                        .frame(width: 407, height: 350).cornerRadius(24)
//                        .overlay(
//                            VStack {
//                                Text("Questions Not Answered")
//                                    .font(.custom("InriaSans-Regular", size: 24))
//                                    .padding(.top, -20)
//                                    .padding()
//                                Rectangle()
//                                    .fill(Color(red: 248/250, green: 129/250, blue: 20/250, opacity: 0.4))
//                                    .frame(width: 225, height: 90).cornerRadius(30)
//                                    .overlay(
//                                        Text("14/100")
//                                            .font(.custom("InriaSans-Regular", size: 35))
//                                    )
//                                Text("Total Score")
//                                    .font(.custom("InriaSans-Regular", size: 24))
//                                    .padding()
//
//                                Rectangle()
//                                    .fill(Color(red: 52/250, green: 199/250, blue: 89/250, opacity: 0.4))
//                                    .frame(width: 225, height: 90).cornerRadius(30)
//                                    .overlay(
//                                        Text("10/100")
//                                            .font(.custom("InriaSans-Regular", size: 35))
//                                    )
//                            }
//                        )
//                    Rectangle()
//                        .fill(.white)
//                        .frame(width: 267, height: 350).cornerRadius(24)
//                        .overlay(
//                            VStack {
//                                Text("Total")
//                                    .font(.custom("InriaSans-Regular", size: 24))
//                                    .padding(.top, -30)
//                                Circle()
//                                    .fill(Color(red: 50/250, green: 166/250, blue: 249/250, opacity: 0.4))
//                                    .frame(width: 150, height: 150)
//                                    .overlay(
//                                        Text("\(total)%")
//                                            .font(.custom("InriaSans-Regular", size: 40))
//                                    )
//                                if total >= 80  {
//                                    Text("PASS")
//                                        .font(.custom("InriaSans-Regular", size: 35))
//                                        .foregroundColor(.green)
//                                        .padding()
//                                } else {
//                                    Text("FAIL")
//                                        .font(.custom("InriaSans-Regular", size: 35))
//                                        .foregroundColor(.green)
//                                        .padding()
//                                }
//                            }
//                        )
//                }
//                HStack {
//                    Spacer()
//                    NavigationLink(destination: ScreeningReportMenuView(session: session)) {
//                        // Next button to navigate to the ScreeningReportView
//                        HStack(spacing: 5) {
//                            Text("Next")
//                                .font(.custom("InriaSans-Regular", size: 25))
//                                .foregroundColor(.white)
//                                .padding(.bottom, 5)
//
//                            Image(systemName: "chevron.right")
//                                .font(.custom("InriaSans-Regular", size: 25))
//                                .foregroundColor(.white)
//                        }.frame(width: 115, height: 53, alignment: .center)
//                         .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
//                         .padding(.top, 30)
//                    }
//                }.frame(maxWidth: 717)
//            }
//        }
//    }
//}
//
//struct ScreeningConfigureReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = ScreeningSession()
//        sesion.loadData(bundleName: "modular")
//        return ScreeningConfigureReportView(session: sesion)
//    }
//}
//
