//
//  WeakestCategoriesView.swift
//  MiddlePages
//
//  Created by Ben Larrison on 12/8/23.
//


import SwiftUI
import Charts



struct WeakestCategoriesView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    @State var selectedTimeRange: String = "Past 3 months"
    @State var selectedCategory: String = "Weakest Category"
    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
    let weakestCategories = ["Weakest Category", "Two Weakest Categories", "Three Weakest Categories"]


    let chartData: [ChartAndGraphModel] = [
        .init(category: "Large Object Manipulation", categoryPercentage: 26, color: .green),
        .init(category: "Motor Skills", categoryPercentage: 26, color: .forestGreen),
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
