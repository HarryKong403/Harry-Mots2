//
//  BasicInfoView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/24/23.
//

import SwiftUI

struct BasicInfoView: View {
   @State private var referralReasonBackgroundInfoText = ""
   @StateObject var session: ScreeningSession
    var body: some View {
        ZStack{
            Color.background.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 30) {
                    Text("Basic Info")
                        .font(.custom("InriaSans-Regular", size: 45))
                        .padding(.vertical, 40)
                    
                    Divider()
                    Text("Screening Date/Time: ")
                        .font(.custom("InriaSans-Regular", size: 24))
                    
                    Divider()
                    Text("ID Number: ")
                        .font(.custom("InriaSans-Regular", size: 24))
                    Text("Child's Name: ")
                        .font(.custom("InriaSans-Regular", size: 24))
                    Text("Date of Birth: ")
                        .font(.custom("InriaSans-Regular", size: 24))
                    VStack(alignment: .leading, spacing: 30) {
                        Text("Age: ")
                            .font(.custom("InriaSans-Regular", size: 24))
                        
                        Divider()
                        Text("Specialist's Name:")
                            .font(.custom("InriaSans-Regular", size: 24))
                        Text("Teacher's/Primary Physicians's Name:")
                            .font(.custom("InriaSans-Regular", size: 24))
                        
                        Divider()
                        Text("City/Province: ")
                            .font(.custom("InriaSans-Regular", size: 24))
                        Text("Screening Location:")
                            .font(.custom("InriaSans-Regular", size: 24))
                        Text("Grade:")
                            .font(.custom("InriaSans-Regular", size: 24))
                        Divider()
                    }
                    VStack(spacing: 30) {
                        
                        referralReason
                        
                        backgroundInfo
                        
                        testsAdministed
                        
                        accommodationInstruction
                    }
                    
                    Spacer()
                }.padding(20)
                }
            }
    }
}

extension BasicInfoView {
    var referralReason: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Reason for Referral")
                    .font(.custom("InriaSans-Regular", size: 24))
                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(maxWidth: 30)
                    .padding(.top, 5)
                Text("i")
                    .font(.system(size: 20, weight: .heavy))
                    .foregroundColor(.white)
                    .padding(.top, 5)
            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
        }
    }
}

extension BasicInfoView {
    var backgroundInfo: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Background Information")
                    .font(.custom("InriaSans-Regular", size: 24))
                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(maxWidth: 30)
                    .padding(.top, 5)
                Text("i")
                    .font(.system(size: 20, weight: .heavy))
                    .foregroundColor(.white)
                    .padding(.top, 5)
                
            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
        }
    }
}
extension BasicInfoView {
    var testsAdministed: some View {
        VStack(alignment: .leading) {
            Text("Test(s) Administered")
                .font(.custom("InriaSans-Regular", size: 24))
            
                List {
                    Section {
                        session.previousTestsHeader
                        HStack(spacing: 210) {
                            Text("NLL-A")
                            Text("75")
                               .padding(.leading, 2)
                            Text( "06/28/2022")
                    }
                        HStack(spacing: 210) {
                            Text("NLL-A")
                            Text("50")
                               .padding(.leading, 2)
                            Text( "01/20/2023")
                    }
                        HStack(spacing: 210) {
                            Text("NLR-A")
                            Text("89")
                               .padding(.leading, 2)
                            Text( "02/02/2023")
                    }
                }
                }
                .scrollContentBackground(.hidden)
                 .padding(.top, -40)
                 .frame(maxWidth: .infinity)
        }
//        HStack {
//            VStack(alignment: .leading) {
//
//                List {
//                    Section {
//                        session.previousTestsHeader
//                    }
//                }
//                //            ZStack {
//                //                Circle()
//                //                    .fill(Color.black)
//                //                    .frame(maxWidth: 30)
//                //                    .padding(.top, 5)
//                //                Text("i")
//                //                    .font(.system(size: 20, weight: .heavy))
//                //                    .foregroundColor(.white)
//                //                    .padding(.top, 5)
//                //
//                //            }.padding(EdgeInsets(top: 30, leading: 5, bottom: 0, trailing: 0))
//            }
//        }
    }
}

extension BasicInfoView {
    var accommodationInstruction: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Accommodation and Instruction")
                    .font(.custom("InriaSans-Regular", size: 24))
        
                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(maxWidth: 30)
                    .padding(.top, 5)
                Text("i")
                    .font(.system(size: 20, weight: .heavy))
                    .foregroundColor(.white)
                    .padding(.top, 5)
                
            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
        }
    }
}

struct ScreeningPreviousTestsHeader: View {
    var body: some View {
        HStack(spacing: 200) {
            Text("Name")
                .font(.custom("InriaSans-Regular", size: 20))
            Text("Score")
                .font(.custom("InriaSans-Regular", size: 20))
            Text("Date")
                .font(.custom("InriaSans-Regular", size: 20))
        }.listRowBackground(Color("ui-commentBackground"))
    }
}

struct BasicInfoView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return BasicInfoView(session: session)
    }
}
