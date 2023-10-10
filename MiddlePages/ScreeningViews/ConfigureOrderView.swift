//
//  ConfigureOrderView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/24/23.
//

import SwiftUI

struct ConfigureOrderView: View {
    @EnvironmentObject var configureOrderViewModel: ConfigureOrderViewModel
    
    @State var previewOrder: Bool = false
    var body: some View {
            ZStack {
                Color.gradientBackground.ignoresSafeArea()
                VStack(alignment: .leading, spacing: 20) {
                    Text("Configure Order")
                        .font(.inriaBold)
                        .frame(maxWidth: .infinity, alignment: .center)
                    Text("""
                        The following items will appear in the report.
                        You can tap and hold to drag items to customize the order of items to display:
                        """)
                        .font(.custom("InriaSans-regular", size: 34))
                        .padding(.bottom, 40)
                    Text("Opt-out")
                        .font(.custom("InriaSans-bold", size: 30))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                    List {
                        ForEach(configureOrderViewModel.OrderItems.indices, id: \.self) { index in
                            let item = configureOrderViewModel.OrderItems[index]
                            HStack {
                                Image(systemName: "line.3.horizontal")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 25, height: 25)
                                    .foregroundColor(.gray)
                                    .offset(y: -3)
                                    .padding(.trailing, 20)
                                if configureOrderViewModel.checkboxStates[index] {
                                    Text(item.name)
                                        .font(.custom("InriaSans-regular", size: 30))
                                        .padding(.bottom, 10)
                                        .foregroundColor(.gray)
                                } else {
                                    Text(item.name)
                                        .font(.custom("InriaSans-regular", size: 30))
                                        .padding(.bottom, 10)
                                }
                                    
                                Spacer()

                                Button(action: {
                                   configureOrderViewModel.checkboxStates[index].toggle()
                                    toggleEachItem(item: item)
                                    
                                }, label: {
                                    Image(systemName: configureOrderViewModel.checkboxStates[index] ? "checkmark.square.fill" : "square")
                                        .resizable()
                                        .scaledToFit()
                                        .foregroundColor(.gray)
                                        .frame(width: 22, height: 22, alignment: .leading)
                                        .background(.white)
                                        .padding(.trailing, 20)
                                })
                            }
                        }.onMove(perform: configureOrderViewModel.moveItem)
                         .listRowSeparator(.hidden)
                         .listRowBackground(Color.gradientBackground)
                        
                    }.listStyle(PlainListStyle())
                        .cornerRadius(10)
                }.padding()
            }
        }
    func toggleEachItem(item: ConfigureOrderModel) {
        if item.name == "Bar Chart" {
            configureOrderViewModel.barChartIsChecked.toggle()
        } else if item.name == "Scatter Plot" {
              configureOrderViewModel.scatterPlotIsChecked.toggle()
        } else if item.name == "Subjective Scoring" {
            configureOrderViewModel.subjectiveScoringIsChecked.toggle()
        } else if item.name == "Pie Chart" {
            configureOrderViewModel.pieChartIsChecked.toggle()
        } else if item.name == "Additional Comments" {
            configureOrderViewModel.additionalComments.toggle()
        } else if item.name == "Line Chart" {
         
        } else if item.name == "Radar Chart" {
            
        } else if item.name == "Observations and Impressions" {
            configureOrderViewModel.ObservationsIsChecked.toggle()
        } else if item.name == "Attention, Emotion and Social Functioning" {
            configureOrderViewModel.attentionIsChecked.toggle()
        } else if item.name == "Risk Summary" {
            configureOrderViewModel.riskSummaryIsChecked.toggle()
        } else if item.name == "Further Testing and Recommendation" {
            configureOrderViewModel.furtherTestingIsChecked.toggle()
        } else if item.name == "Accommodation and Instruction" {
            configureOrderViewModel.accommodationIsChecked.toggle()
        } else if item.name == "Technology Details(AAC device i.e" {
            configureOrderViewModel.technologyDetailsIsChecked.toggle()
        } else if item.name == "Test Scores" {
            configureOrderViewModel.TestScoresIsChecked.toggle()
        } else if item.name == "Summary of Conclusions" {
            configureOrderViewModel.SummaryOfConclusionIsChecked.toggle()
        }
    }
}

struct ConfigureOrderView_previews: PreviewProvider {
   static let configureOrderViewModel: ConfigureOrderViewModel = ConfigureOrderViewModel(OrderItems: [ConfigureOrderModel(name: "Subjective Scoring")])
    static var previews: some View {
        ConfigureOrderView()
            .environmentObject(configureOrderViewModel)
           // .environmentObject(SessionViewModel())
    }
}


