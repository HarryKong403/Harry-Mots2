//
//  ScreeningConfigureReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/3/23.
//

import SwiftUI

struct ScreeningConfigureReportView: View {
    @StateObject var session: ScreeningSession
    @State var selectedTimeRange: String = "Past 3 months"
    
    @State var total: Int = 79
    
    let timeRange = ["Past 3 months", "Past 6 months", "Past 1 year", "Past 3 years", "All"]
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            VStack(spacing: 40) {
                Text("Configure Report")
                    .bold()
                    .font(.custom("InriaSans-Regular", size: 48))
                    .padding(.top, -70)
                Rectangle()
                    .fill(.white)
                    .frame(width: 717, height: 440).cornerRadius(24)
                    .overlay(
                        VStack {
                            Text("Worse 3 categories")
                                .bold()
                                .font(.custom("InriaSans-Regular", size: 35))
                                .padding(.top, 20)
                            Picker("Time range", selection: $selectedTimeRange) {
                                ForEach(timeRange, id: \.self) {
                                    Text("\($0)")
                                        
                                }
                            }.pickerStyle(.segmented).cornerRadius(10)
                             .colorMultiply(.orange)
                             .frame(width: 600)
                
                            VStack(spacing: 50){
                                HStack {
                                    Rectangle()
                                        .fill(.green)
                                        .frame(width: 500, height: 1)
                                    Text("Excellent")
                                        .font(.custom("InriaSans-Regular", size: 18))
                                        .frame(maxWidth: 71)
                                }
                                HStack {
                                    Rectangle()
                                        .fill(.blue)
                                        .frame(width: 500, height: 1)
                                    Text("Good")
                                        .font(.custom("InriaSans-Regular", size: 18))
                                        .frame(maxWidth: 71)
                                }
                                HStack {
                                    Rectangle()
                                        .fill(.red)
                                        .frame(width: 500, height: 1)
                                    Text("Needs to \nimprove")
                                        .font(.custom("InriaSans-Regular", size: 18))
                                        .frame(maxWidth: 71)
                                }
                            }.padding(.top, 30)
                            .overlay{
                                HStack(spacing: 70) {
                                    VStack {
                                        Text("46%")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                        Rectangle()
                                            .fill(.blue)
                                            .frame(width: 75, height: 150, alignment: .bottom)
                                            .cornerRadius(10)
                                        Text("Cat 1")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                    }
                                    .padding(.bottom, 10)
                                    VStack {
                                        Text("25%")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                        Rectangle()
                                            .fill(.orange)
                                            .frame(width: 75, height: 90)
                                            .cornerRadius(10)
                                        Text("Cat 2")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                    }
                                     .padding(.bottom, -50)
                                    VStack {
                                        Text("86%")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                        Rectangle()
                                            .fill(.green)
                                            .frame(width: 75, height: 190)
                                            .cornerRadius(10)
                                        Text("Cat 3")
                                            .font(.custom("InriaSans-Regular", size: 20))
                                    }.padding(.bottom, 50)
                                }
                                 .padding(.trailing, 70)
                                 .padding(.top, 130)
                                }
                            Spacer()
                        }
                    )
                HStack(spacing: 40) {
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
                                        Text("\(total)%")
                                            .font(.custom("InriaSans-Regular", size: 40))
                                    )
                                if total >= 80  {
                                    Text("PASS")
                                        .font(.custom("InriaSans-Regular", size: 35))
                                        .foregroundColor(.green)
                                        .padding()
                                } else {
                                    Text("FAIL")
                                        .font(.custom("InriaSans-Regular", size: 35))
                                        .foregroundColor(.green)
                                        .padding()
                                }
                            }
                        )
                }
                HStack {
                    Spacer()
                    NavigationLink(destination: ScreeningTestScoresView(session: session)) {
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
                            .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(25)
                            .padding(.top, 30)
                    }
                }.frame(maxWidth: 717)
            }
        }
    }
}

struct ScreeningConfigureReportView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningConfigureReportView(session: sesion)
    }
}
