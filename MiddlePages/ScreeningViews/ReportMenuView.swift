//
//  ScreeningTestScores.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/19/23.
//

import SwiftUI

struct ReportMenuView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @State private var scatImage: UIImage? = UIImage()

    @State private var searchText = ""
    @State private var isShowingTestScore = false
    @StateObject var orderModel: ConfigureOrderViewModel = ConfigureOrderViewModel(OrderItems: [ConfigureOrderModel(name: "Run")])
    

    var body: some View {
 
        NavigationView {
            ZStack{
                Color.gradientBackground.ignoresSafeArea()
                VStack(spacing: 20) {
                    Text("Construct Your Report")
                        .font(.inriaBold)
                    Text("Go Through Each Module to Customize the Elements in Your Final Report")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(Color.gray)
                        .multilineTextAlignment(.center)
                        .frame(width: 700)
                        .padding(.bottom, 100)
          
                    testScoreButton
                    
                    configureGraph
                    
                    summaryButton
                    
                    configureOrder
                    
                    previewButton
                    Spacer()
                }
            }
        }.navigationViewStyle(StackNavigationViewStyle())
        .onAppear(){
            print("Save model")
            saveFromModelToJSON()
            print(getScoresFromJSON()!)
        }
    }
    func getScoresFromJSON() -> [Int]?{
        do {
            // Get the URL for the app's documents directory
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            
            // Append the file name "session.json" to the documents directory URL
            let fileURL = documentsURL.appendingPathComponent("session.json")
            
            // Load JSON data from the file in the documents directory
            let data = try Data(contentsOf: fileURL)
            
            // Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "scores" array from JSON
                if let scores = json["scores"] as? [Int] {

                    if manualScores == .low {
                        return [70,100,15,85,45,84,20]
                    } else if manualScores == .medium{
                        return [70,35,15,75,45,84,30]
                    } else if manualScores == .medium2{
                        return [70,35,15,18,45,74,30]
                    } else if manualScores == .medium3{
                        return [70,35,25,35,45,84,32]
                    } else if manualScores == .high {
                        return [100,77,75,85,72,84,76]
                    } else {
                        return scores
                    }
                    //return scores
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
        
        return nil
    }
    func saveFromModelToJSON(){
        
        
        // Get the URL for the Documents directory
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("Error: Could not access Documents directory")
            return
        }
        
        // Specify the filename and extension of the JSON file in the app bundle
        let bundleFilename = "session.json"
        
        // Get the URL for the JSON file in the app bundle
        guard let bundleURL = Bundle.main.url(forResource: bundleFilename, withExtension: nil) else {
            print("Error: Could not locate JSON file in the app bundle")
            return
        }
        
        // Specify the destination URL in the Documents directory
        let destinationURL = documentsDirectory.appendingPathComponent(bundleFilename)
        
        do {
            // Check if the file already exists in the Documents directory
            if FileManager.default.fileExists(atPath: destinationURL.path) {
                do {
                    // Delete the existing file
                    try FileManager.default.removeItem(at: destinationURL)
                    print("Existing file deleted from Documents directory")
                } catch {
                    print("Error deleting existing file:", error)
                    return
                }
            }
            
            // Copy the JSON file from the app bundle to the Documents directory
            try FileManager.default.copyItem(at: bundleURL, to: destinationURL)
            print("JSON file copied to Documents directory")
        } catch {
            print("Error copying JSON file:", error)
        }



    }
}

extension ReportMenuView{
    var testScoreButton: some View {
        NavigationLink(destination: TestScoresView().environmentObject(sessionViewModel)) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "book.circle")
                            .resizable()
                            .frame(width: 50, height: 50, alignment: .center)
                        
                        Text("View Test Scores")
                            .font(.custom("InriaSans-Regular", size: 36))
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(15)
            }
        }
    }
class ImageStore: ObservableObject {
    @Published var image1: UIImage? = nil
    @Published var image2: UIImage? = nil
    @Published var image3: UIImage? = nil
    @Published var image4: UIImage? = nil
}

extension ReportMenuView{
    

    var configureGraph: some View{
        NavigationLink(destination: ConfigureReportView(scatImage: $scatImage).environmentObject(sessionViewModel)) {
            ZStack {
                HStack(spacing: 20){
                    Image(systemName: "chart.line.uptrend.xyaxis.circle")
                        .resizable()
                        .frame(width: 50, height: 50, alignment: .center)
                    Text("Configure Graphs")
                        .font(.custom("InriaSans-Regular", size: 36))
                }.frame(width: 390, alignment: .leading)
            }
            .foregroundColor(.white)
            .frame(width: 650, height: 80)
            .background(Color.gray).cornerRadius(15)
        }
    }
}

extension ReportMenuView{
    var summaryButton: some View{
            NavigationLink(destination: ReviewSummaryView()) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "square.and.pencil.circle")
                            .resizable()
                            .frame(width: 50, height: 50)
                        Text("Fill-Out Summaries")
                            .font(.custom("InriaSans-Regular", size: 36))
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(10)
            }
    }
}

extension ReportMenuView {
    var configureOrder: some View {
        NavigationLink(destination: ConfigureOrderView()) {
            ZStack {
                HStack(spacing: 20){
                    Image(systemName: "list.bullet.circle")
                        .resizable()
                        .frame(width: 50, height: 50)
                    Text("Configure Order")
                        .font(.custom("InriaSans-Regular", size: 36))
                }.frame(width: 390, alignment: .leading)
            }
             .foregroundColor(.white)
             .frame(width: 650, height: 80)
             .background(Color.gray).cornerRadius(10)
        }
    }
}
extension ReportMenuView{
    var previewButton: some View{
        NavigationLink(destination: FinalReportPreviewView(scatImage: $scatImage).environmentObject(sessionViewModel)) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "newspaper.circle")
                            .resizable()
                            .frame(width: 50, height: 50)
                        Text("Preview Final Report")
                            .font(.custom("InriaSans-Regular", size: 36))
                          
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(10)
            }

    }
}

#Preview {
     ReportMenuView()
        .environmentObject(SessionViewModel())
}

