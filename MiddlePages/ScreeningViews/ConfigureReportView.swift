//
//  ConfigureReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/3/23.


import SwiftUI
import Charts
import SwiftUICharts
import WebKit


struct ConfigureReportView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    @State var scoreValue: Float = 0.0
    
    @State private var selectedSession = 1 //The index to the sessionOptions Array
    let sessionOptions = ["Last Session", "Current Session"]
    
    @State private var meanString: String = "100%"
    @State private var medianString: String = "100%"
    @State private var deviationString: String = "0"

    let diagramTypes = ["Total Score", "Top Category Skipped", "Areas of Strength", "Bar Chart", "Scatter Plot", "Pie Chart", "Radar Chart", "Average/Mean", "Median", "Standard Deviation & Variance", "Weakest Categories"]
    
        var diagramStates: [String: Binding<Bool>] {
            [
                "Bar Chart": $sessionViewModel.barChartIsChecked,
                "Scatter Plot": $sessionViewModel.scatterChartIsChecked,
                "Pie Chart": $sessionViewModel.pieChartIsChecked,
                "Radar Chart": $sessionViewModel.radarChartIsChecked
    
            ]
        }

    let lastSession: [ChartAndGraphModel] = [
        .init(category: "Reflexes", categoryPercentage: 48, color: .blue ),
        .init(category: "Stationary", categoryPercentage: 68, color: .green ),
        .init(category: "Locomotion", categoryPercentage: 45, color: .orange ),
        .init(category: "Movement", categoryPercentage: 65, color: .purple),
        .init(category: "Grasping", categoryPercentage: 35, color: .red),
        .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
        .init(category: "Object Manipulation", categoryPercentage: 92, color: .yellow)
    ]
    
    let currentSession: [ChartAndGraphModel]
    
    @State private var chartData: [ChartAndGraphModel]
    init(){
        //Fetch last session here
        
        //Set chartData to current session as default session
        self.currentSession = [
            .init(category: "Reflexes", categoryPercentage: 49, color: .blue ),
            .init(category: "Stationary", categoryPercentage: 67, color: .green ),
            .init(category: "Locomotion", categoryPercentage: 53, color: .orange ),
            .init(category: "Movement", categoryPercentage: 72, color: .purple),
            .init(category: "Grasping", categoryPercentage: 35, color: .red),
            .init(category: "Visual Motor Integration", categoryPercentage: 19,color: .teal),
            .init(category: "Object Manipulation", categoryPercentage: 95, color: .yellow)
        ]
        
        self.chartData = currentSession
    }
    func calculateMean(session: [ChartAndGraphModel]) -> Float{
        guard !session.isEmpty else {
            //Session empty
            return 0.0
        }
        
        let sum = session.reduce(0.0) { $0 + Double($1.categoryPercentage) }
        
        return Float(sum) / Float(session.count)
    }
    
    func calculateMedian(session: [ChartAndGraphModel]) -> Float {
        guard !session.isEmpty else {
            return 0.0
        }
        
        let sortedData = session.sorted{ $0.categoryPercentage < $1.categoryPercentage }
        let count = sortedData.count
        
        if count % 2 == 0 {
            //Return the average of the two middle values
            let middle1 = sortedData[count / 2 - 1].categoryPercentage
            let middle2 = sortedData[count / 2].categoryPercentage
            return Float((middle1 + middle2)) / 2.0
        } else {
            //Return the middle value
            return Float(sortedData[count / 2].categoryPercentage)
        }
        
    }
    func calculateStandardDeviation(session: [ChartAndGraphModel]) -> Float {
        guard !session.isEmpty else {
            return 0.0
        }
        
        let n = Float(session.count)
        let mean = session.reduce(0.0) { $0 + Float($1.categoryPercentage) } / n
        
        let sumOfSquaredDifferences = session.reduce(0.0) { sum, model in
            let difference = Float(model.categoryPercentage) - mean
            return sum + Double(difference * difference)
        }
        
        return sqrt(Float(sumOfSquaredDifferences) / n)
    }
    
    func updateCharts() {
        if selectedSession == 0{
            self.chartData = lastSession
        } else if selectedSession == 1 {
            self.chartData = currentSession
        } else {
            //Unconfigured Data Selection
        }
        let meanValue = calculateMean(session: self.chartData)
        self.meanString = "\(Int(meanValue))%"
        
        let medianValue = calculateMedian(session: self.chartData)
        self.medianString = "\(Int(medianValue))%"
        
        let deviationValue = calculateStandardDeviation(session: self.chartData)
        self.deviationString = "\(Int(deviationValue))%"
    
    }


    var body: some View {

        ZStack {
            Color.gradientBackground.ignoresSafeArea()
            VStack{
                HStack{
                    Picker("Session", selection: $selectedSession) {
                        ForEach(0..<sessionOptions.count, id: \.self) { index in
                            Text(sessionOptions[index])
                                .tag(index)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.leading)
                    .onAppear(){
                        updateCharts()
                    }
                    .onChange(of: selectedSession){ newValue in
                        updateCharts()
                    }
                    patientProfile
                        .padding([.leading,.trailing])
                }
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 40) {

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
                        stats
                        charts
                        
                        
                    }
                
                }

                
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
        .init(category: "Large Object Manipulation", categoryPercentage: 26, color: .green),
        .init(category: "Motor Skills", categoryPercentage: 26, color: .green),
        .init(category: "Stationary", categoryPercentage: 66, color: .blue),
        .init(category: "Locomotion", categoryPercentage: 66, color: .blue),
        .init(category: "Movement", categoryPercentage: 66, color: .blue),
        .init(category: "Grasping", categoryPercentage: 89, color: .orange),
        .init(category: "Visual Motor Integration", categoryPercentage: 89, color: .orange),
        .init(category: "Reflex", categoryPercentage: 89, color: .orange)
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
    var charts: some View {
        VStack {
            
            if sessionViewModel.barChartIsChecked {
                barChart
            }
            
            if sessionViewModel.scatterChartIsChecked{
                scatterChart
            }
            
            if sessionViewModel.pieChartIsChecked{
                // pie chart
            }
            
            if sessionViewModel.radarChartIsChecked {
                // radar chart
            }
            
            if sessionViewModel.weakestChartIsChecked {
                WeakestCategoriesView()
            }
            
            if sessionViewModel.topCategorySkippedIsChecked {
                unansweredQuestions
            }
            
        }
        
    }
}

extension ConfigureReportView {
    var stats: some View {
        VStack {
            HStack{
                if sessionViewModel.medianIsChecked {
                    median
                }
                
                if sessionViewModel.averageMeanIsChecked{
                    average
                }
                
                if sessionViewModel.stdDeviationIsChecked{
                    deviation
                }
            }
            
        }
        
    }
}


extension ConfigureReportView {
    var diagrams: some View {
        VStack {
                    
            //Row 1
            HStack{
                CheckBoxViewModel(isChecked: $sessionViewModel.barChartIsChecked)
                Text("Bar Chart")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.barChartIsChecked.wrappedValue.toggle()
                    }

                
                CheckBoxViewModel(isChecked: $sessionViewModel.scatterChartIsChecked)
                Text("Scatter Plot")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.scatterChartIsChecked.wrappedValue.toggle()
                    }

                
                CheckBoxViewModel(isChecked: $sessionViewModel.pieChartIsChecked)
                Text("Pie Chart")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.pieChartIsChecked.wrappedValue.toggle()
                    }

                
                CheckBoxViewModel(isChecked: $sessionViewModel.radarChartIsChecked)
                Text("Radar Chart")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.radarChartIsChecked.wrappedValue.toggle()
                    }

                
            }
            .padding([.leading,.trailing, .top])

            //Row 2
            
            HStack {
                CheckBoxViewModel(isChecked: $sessionViewModel.averageMeanIsChecked)
                Text("Average/Mean")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.averageMeanIsChecked.wrappedValue.toggle()
                    }

                
                CheckBoxViewModel(isChecked: $sessionViewModel.medianIsChecked)
                Text("Median")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.medianIsChecked.wrappedValue.toggle()
                    }

                
                CheckBoxViewModel(isChecked: $sessionViewModel.stdDeviationIsChecked)
                Text("Standard Deviation & Variance")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.stdDeviationIsChecked.wrappedValue.toggle()
                    }

            }
            
            //Row 3
            
            HStack {
                CheckBoxViewModel(isChecked: $sessionViewModel.strengthIsChecked)
                Text("Areas of Strength")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.strengthIsChecked.wrappedValue.toggle()
                    }
                
                
                CheckBoxViewModel(isChecked: $sessionViewModel.topCategorySkippedIsChecked)
                Text("Top Category Skipped")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.topCategorySkippedIsChecked.wrappedValue.toggle()
                    }
                
                
                CheckBoxViewModel(isChecked: $sessionViewModel.weakestChartIsChecked)
                Text("Weakest Categories")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .onTapGesture {
                        $sessionViewModel.weakestChartIsChecked.wrappedValue.toggle()
                    }
                
            }
            .padding([.leading,.trailing, .bottom])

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
    var average: some View {
        VStack {
            Text("Average/Mean")
                .font(.custom("InriaSans-Regular", size: 24))
                .bold()
                .foregroundColor(.white)
                .padding()
            Text(meanString)
                .font(.custom("InriaSans-Regular", size: 35))
                .foregroundColor(.white)
                .bold()
                .padding(25)
                .padding(.horizontal, 30)
                .background(Color.accentColor)
                .cornerRadius(30)
        }
        .frame(width: UIScreen.main.bounds.width / 4)
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
    }
    
    var median: some View {
        VStack {
            Text("Median")
                .font(.custom("InriaSans-Regular", size: 24))
                .bold()
                .foregroundColor(.white)
                .padding()
            Text(medianString)
                .font(.custom("InriaSans-Regular", size: 35))
                .foregroundColor(.white)
                .bold()
                .padding(25)
                .padding(.horizontal, 30)
                .background(Color.accentColor)
                .cornerRadius(30)
        }
        .frame(width: UIScreen.main.bounds.width / 4)
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
    }
    var deviation: some View {
        VStack {
            Text("Standard Deviation")
                .font(.custom("InriaSans-Regular", size: 24))
                .bold()
                .foregroundColor(.white)
                .padding()
            Text(deviationString)
                .font(.custom("InriaSans-Regular", size: 35))
                .foregroundColor(.white)
                .bold()
                .padding(25)
                .padding(.horizontal, 30)
                .background(Color.accentColor)
                .cornerRadius(30)
        }
        .frame(width: UIScreen.main.bounds.width / 4)
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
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
