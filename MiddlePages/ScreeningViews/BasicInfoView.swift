//
//  BasicInfoView.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/19/23.


import SwiftUI

struct BasicInfoView: View {
   @State private var referralReasonBackgroundInfoText = ""
   @StateObject var session: SessionModel
    var body: some View {
        ZStack{
            Color.gradientBackground.ignoresSafeArea()
            ScrollView {
                Text("Patient Information Overview")
                    .font(.inriaBold)
                    .padding(.vertical, 40)
                    .frame(alignment: .center)

                VStack{
                    ZStack{
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 200, height: 200, alignment: .center)
                            .foregroundColor(.gray)
                            .padding(.bottom, 20)
                    }
                    HStack{
                        ID
                        name
                        birthdate
                    }
                }
                VStack() {

                    date
                    age
                    grade
                    specialist
                    teacher
                    city
                    location


                    VStack(spacing: 30) {

                        referralReason

                        backgroundInfo
                        
                        accommodationInstruction

                        testsAdministed
                        
                        externalTests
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
                HStack {
                    Text("Reason for Referral:")
                        .font(.custom("InriaSans-Regular", size: 30))
                        .bold()
    
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(Color.gray)
                        .font(.system(size: 25, weight: .heavy))
                }.padding(.top)
                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
          
              
        }
    }
}

extension BasicInfoView {
    var backgroundInfo: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack {
                Text("Background Information")
                    .font(.custom("InriaSans-Regular", size: 30))
                    .bold()
                Image(systemName: "info.circle.fill")
                    .foregroundColor(Color.gray)
                    .font(.system(size: 25, weight: .heavy))
            }
                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
        }
    }
}

extension BasicInfoView {
    var testsAdministed: some View {
        VStack(alignment: .leading) {
                HStack {
                    Text("Test(s) Administered")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(.leading, 20)
                    
                    Image(systemName: "info.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(Color.gray)
                        .frame(width: 25)
                    
                }
                List {
                    Section {
                        session.previousTestsHeader
                            .padding(.trailing, 50)
                        HStack {
                            Text("1")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLL-A")
                                Text("75")
                                Text( "06/28/2022")
                            }
                        }
                        HStack {
                            Text("2")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLL-A")
                                Text("50")
                                Text( "01/20/2023")
                            }
                        }
                        HStack {
                            Text("3")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLR-A")
                                Text("89")
                                Text( "02/02/2023")
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .padding(.top, -40)
                .frame(maxWidth: 720, minHeight: 200)
        }.padding(.leading, -18)
    }
}

extension BasicInfoView {
    var accommodationInstruction: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack {
                    Text("Accommodation and Instruction")
                        .font(.custom("InriaSans-Regular", size: 30))
                        .bold()
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(Color.gray)
                        .font(.system(size: 25, weight: .heavy))
                }

                Rectangle()
                    .fill(Color("ui-commentBackground"))
                    .frame(minWidth: 695, minHeight: 200)
                    .cornerRadius(5)
            }
        }
    }
}
extension BasicInfoView{
    var ID: some View{
        VStack{
            Text("ID Number:")
                .font(.inriaSmall)
                .foregroundColor(.gray)

            Text("123456789")
                .font(.inriaSmall)
                .padding()
                .background(Color("AccentColor").opacity(0.5))
                .cornerRadius(30)
        }
    }
}
extension BasicInfoView{
    var name: some View{
        VStack{
            Text("Patients Name:")
                .font(.inriaSmall)
                .foregroundColor(.gray)

            Text("John Doe")
                .font(.inriaSmall)
                .padding()
                .background(Color("AccentColor").opacity(0.5))
                .cornerRadius(30)
        }
    }
}
extension BasicInfoView{
    var birthdate: some View{
        VStack{
            Text("Date of Birth:")
                .font(.inriaSmall)
                .foregroundColor(.gray)

            Text("12/31/2012")
                .font(.inriaSmall)
                .padding()
                .background(Color("AccentColor").opacity(0.5))
                .cornerRadius(30)
        }
    }
}

extension BasicInfoView{
    var date: some View{
        HStack{
            Image(systemName: "calendar.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .padding(.trailing, 10)
                .foregroundColor(.gray)
            Text("Screening Date/Time:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("04/20/23")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}
extension BasicInfoView{
    var age: some View{
        HStack{
            Image(systemName: "leaf.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .padding(.trailing, 10)
                .foregroundColor(.gray)
            Text("Age:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("11 Years Old")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}
extension BasicInfoView{
    var grade: some View{
        HStack{
            ZStack{
                Image(systemName: "circle.fill")
                    .resizable()
                                    .frame(width: 40, height: 40)
                                    .padding(.trailing, 10)
                                    .foregroundColor(.gray)
                Image(systemName: "pencil.and.ruler")
                    .resizable()
                                    .frame(width: 20, height: 20)
                                    .padding(.trailing, 10)
                                    .foregroundColor(Color("ui-background"))
            }
            Text("Grade:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("4th Grade")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}

extension BasicInfoView{
    var specialist: some View{
        HStack{
            ZStack{
                Image(systemName: "circle.fill")
                    .resizable()
                                    .frame(width: 40, height: 40)
                                    .padding(.trailing, 10)
                                    .foregroundColor(.gray)
                Image(systemName: "eyeglasses")
                    .resizable()
                                    .frame(width: 30, height: 15)
                                    .padding(.trailing, 10)
                                    .foregroundColor(Color("ui-background"))
            }
            Text("Specialist's Name:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("Albin Taro")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}

extension BasicInfoView{
    var teacher: some View{
        HStack{
            Image(systemName: "graduationcap.circle.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .padding(.trailing, 10)
                    .foregroundColor(.gray)

            Text("Teacher/Physician's Name:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("Romaric Allahramadji")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}

extension BasicInfoView{
    var city: some View{
        HStack{
            Image(systemName: "mappin.circle.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .padding(.trailing, 10)
                    .foregroundColor(.gray)

            Text("City/Province:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("San Jose")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}

extension BasicInfoView{
    var location: some View{
        HStack{
            ZStack{
                Image(systemName: "circle.fill")
                    .resizable()
                                    .frame(width: 40, height: 40)
                                    .padding(.trailing, 10)
                                    .foregroundColor(.gray)
                Image(systemName: "door.left.hand.closed")
                    .resizable()
                                    .frame(width: 20, height: 25)
                                    .padding(.trailing, 10)
                                    .foregroundColor(Color("ui-background"))
            }
            Text("Screening Location:")
                .font(.custom("InriaSans-Regular", size: 24))
            Spacer()
            Text("CHS Room 345")
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.trailing, 30)
        }
        .padding()
        .background(Color(.gray).opacity(0.2))
        .cornerRadius(30)
    }
}

extension BasicInfoView {
    var externalTests: some View {
            VStack(alignment: .leading) {
                HStack {
                    Text("External Test(s)")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(.leading, 20)
                    
                    Image(systemName: "info.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(Color.gray)
                        .frame(width: 25)
                }
                List {
                    Section {
                        session.previousTestsHeader
                            .padding(.trailing, 50)
                        HStack {
                            Text("1")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLL-A")
                                Text("75")
                                Text( "06/28/2022")
                            }
                        }
                        HStack {
                            Text("2")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLL-A")
                                Text("50")
                                    .padding(.trailing, 5)
                                Text( "01/20/2023")
                            }
                        }
                        HStack {
                            Text("3")
                                .padding(.trailing, 30)
                            HStack(spacing: 200) {
                                Text("NLR-A")
                                Text("89")
                                Text( "02/02/2023")
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .padding(.top, -40)
                .frame(maxWidth: 720, minHeight: 200)
            }.padding(.leading, -18)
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
        let session = SessionModel();
        session.loadData(bundleName: "modular")
        return BasicInfoView(session: session)
    }
}

//
//import SwiftUI
//
//struct ScreeningBasicInfoView: View {
//   @State private var referralReasonBackgroundInfoText = ""
//   @StateObject var session: ScreeningSession
//    var body: some View {
//        ZStack{
//            Color.background.ignoresSafeArea()
//            ScrollView {
//                VStack(alignment: .leading, spacing: 30) {
//                    Text("Basic Info")
//                        .font(.custom("InriaSans-Regular", size: 45))
//                        .padding(.vertical, 40)
//
//                    Divider()
//                    Text("Screening Date/Time: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//
//                    Divider()
//                    Text("ID Number: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    Text("Child's Name: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    Text("Date of Birth: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    VStack(alignment: .leading, spacing: 30) {
//                        Text("Age: ")
//                            .font(.custom("InriaSans-Regular", size: 24))
//
//                        Divider()
//                        Text("Specialist's Name:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Teacher's/Primary Physicians's Name:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//
//                        Divider()
//                        Text("City/Province: ")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Screening Location:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Grade:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Divider()
//                    }
//                    VStack(spacing: 30) {
//
//                        referralReason
//
//                        backgroundInfo
//
//                        testsAdministed
//
//                        accommodationInstruction
//                    }
//
//                    Spacer()
//                }.padding(20)
//                }
//            }
//    }
//}
//
//extension ScreeningBasicInfoView {
//    var referralReason: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Reason for Referral")
//                    .font(.custom("InriaSans-Regular", size: 24))
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//
//extension ScreeningBasicInfoView {
//    var backgroundInfo: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Background Information")
//                    .font(.custom("InriaSans-Regular", size: 24))
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//extension ScreeningBasicInfoView {
//    var testsAdministed: some View {
//        VStack(alignment: .leading) {
//            Text("Test(s) Administered")
//                .font(.custom("InriaSans-Regular", size: 24))
//
//                List {
//                    Section {
//                        session.previousTestsHeader
//                        HStack(spacing: 210) {
//                            Text("NLL-A")
//                            Text("75")
//                               .padding(.leading, 2)
//                            Text( "06/28/2022")
//                    }
//                        HStack(spacing: 210) {
//                            Text("NLL-A")
//                            Text("50")
//                               .padding(.leading, 2)
//                            Text( "01/20/2023")
//                    }
//                        HStack(spacing: 210) {
//                            Text("NLR-A")
//                            Text("89")
//                               .padding(.leading, 2)
//                            Text( "02/02/2023")
//                    }
//                }
//                }
//                .scrollContentBackground(.hidden)
//                 .padding(.top, -40)
//                 .frame(maxWidth: .infinity)
//        }
////        HStack {
////            VStack(alignment: .leading) {
////
////                List {
////                    Section {
////                        session.previousTestsHeader
////                    }
////                }
////                //            ZStack {
////                //                Circle()
////                //                    .fill(Color.black)
////                //                    .frame(maxWidth: 30)
////                //                    .padding(.top, 5)
////                //                Text("i")
////                //                    .font(.system(size: 20, weight: .heavy))
////                //                    .foregroundColor(.white)
////                //                    .padding(.top, 5)
////                //
////                //            }.padding(EdgeInsets(top: 30, leading: 5, bottom: 0, trailing: 0))
////            }
////        }
//    }
//}
//
//extension ScreeningBasicInfoView {
//    var accommodationInstruction: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Accommodation and Instruction")
//                    .font(.custom("InriaSans-Regular", size: 24))
//
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//
//struct BasicInfoView_Previews: PreviewProvider {
//    static var previews: some View {
//        let session = ScreeningSession();
//        session.loadData(bundleName: "modular")
//        return ScreeningBasicInfoView(session: session)
//    }
//}
//
//
////
////  BasicInfoView.swift
////  MiddlePages
////
////  Created by Romaric Allahramadji on 6/24/23.
////
//
//import SwiftUI
//
//struct BasicInfoView: View {
//   @State private var referralReasonBackgroundInfoText = ""
//   @StateObject var session: SessionModel
//    var body: some View {
//        ZStack{
//            Color.background.ignoresSafeArea()
//            ScrollView {
//                VStack(alignment: .leading, spacing: 30) {
//                    Text("Basic Info")
//                        .font(.custom("InriaSans-Regular", size: 45))
//                        .padding(.vertical, 40)
//
//                    Divider()
//                    Text("Screening Date/Time: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//
//                    Divider()
//                    Text("ID Number: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    Text("Child's Name: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    Text("Date of Birth: ")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                    VStack(alignment: .leading, spacing: 30) {
//                        Text("Age: ")
//                            .font(.custom("InriaSans-Regular", size: 24))
//
//                        Divider()
//                        Text("Specialist's Name:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Teacher's/Primary Physicians's Name:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//
//                        Divider()
//                        Text("City/Province: ")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Screening Location:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Text("Grade:")
//                            .font(.custom("InriaSans-Regular", size: 24))
//                        Divider()
//                    }
//                    VStack(spacing: 30) {
//
//                        referralReason
//
//                        backgroundInfo
//
//                        testsAdministed
//
//                        accommodationInstruction
//                    }
//
//                    Spacer()
//                }.padding(20)
//                }
//            }
//    }
//}
//
//extension BasicInfoView {
//    var referralReason: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Reason for Referral")
//                    .font(.custom("InriaSans-Regular", size: 24))
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//
//extension BasicInfoView {
//    var backgroundInfo: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Background Information")
//                    .font(.custom("InriaSans-Regular", size: 24))
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//extension BasicInfoView {
//    var testsAdministed: some View {
//        VStack(alignment: .leading) {
//            Text("Test(s) Administered")
//                .font(.custom("InriaSans-Regular", size: 24))
//
//                List {
//                    Section {
//                        session.previousTestsHeader
//                        HStack(spacing: 210) {
//                            Text("NLL-A")
//                            Text("75")
//                               .padding(.leading, 2)
//                            Text( "06/28/2022")
//                    }
//                        HStack(spacing: 210) {
//                            Text("NLL-A")
//                            Text("50")
//                               .padding(.leading, 2)
//                            Text( "01/20/2023")
//                    }
//                        HStack(spacing: 210) {
//                            Text("NLR-A")
//                            Text("89")
//                               .padding(.leading, 2)
//                            Text( "02/02/2023")
//                    }
//                }
//                }
//                .scrollContentBackground(.hidden)
//                 .padding(.top, -40)
//                 .frame(maxWidth: .infinity)
//        }
////        HStack {
////            VStack(alignment: .leading) {
////
////                List {
////                    Section {
////                        session.previousTestsHeader
////                    }
////                }
////                //            ZStack {
////                //                Circle()
////                //                    .fill(Color.black)
////                //                    .frame(maxWidth: 30)
////                //                    .padding(.top, 5)
////                //                Text("i")
////                //                    .font(.system(size: 20, weight: .heavy))
////                //                    .foregroundColor(.white)
////                //                    .padding(.top, 5)
////                //
////                //            }.padding(EdgeInsets(top: 30, leading: 5, bottom: 0, trailing: 0))
////            }
////        }
//    }
//}
//
//extension BasicInfoView {
//    var accommodationInstruction: some View {
//        HStack {
//            VStack(alignment: .leading) {
//                Text("Accommodation and Instruction")
//                    .font(.custom("InriaSans-Regular", size: 24))
//
//                Rectangle()
//                    .fill(Color("ui-commentBackground"))
//                    .frame(minWidth: 695, minHeight: 200)
//                    .cornerRadius(5)
//            }
//            ZStack {
//                Circle()
//                    .fill(Color.black)
//                    .frame(maxWidth: 30)
//                    .padding(.top, 5)
//                Text("i")
//                    .font(.system(size: 20, weight: .heavy))
//                    .foregroundColor(.white)
//                    .padding(.top, 5)
//
//            }.padding(EdgeInsets(top: 40, leading: 5, bottom: 0, trailing: 0))
//        }
//    }
//}
//
//struct ScreeningPreviousTestsHeader: View {
//    var body: some View {
//        HStack(spacing: 200) {
//            Text("Name")
//                .font(.custom("InriaSans-Regular", size: 20))
//            Text("Score")
//                .font(.custom("InriaSans-Regular", size: 20))
//            Text("Date")
//                .font(.custom("InriaSans-Regular", size: 20))
//        }.listRowBackground(Color("ui-commentBackground"))
//    }
//}
//
//struct BasicInfoView_Previews: PreviewProvider {
//    static var previews: some View {
//        let session = SessionModel();
//        session.loadData(bundleName: "modular")
//        return BasicInfoView(session: session)
//    }
//}
