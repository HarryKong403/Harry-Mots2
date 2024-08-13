

import SwiftUI
import Charts
import WebKit
import CoreData



//Custom color

extension Color {
    static let forestGreen = Color(red: 34/255, green: 139/255, blue: 34/255)
    static let lightGray = Color(red: 152/255, green: 152/255, blue: 152/255)
    
    static let gradientBar = LinearGradient(
        gradient: Gradient(colors: [Color.lightGray, Color.forestGreen]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

/* Here is the implementation of the main ConfigureReportView Struct
 This main struct contains all of the connections to the model, state var, bindings, computed variables,
 functions to update the graphs in real-time, & bindings to persist the configuration.
 
 This view includes many variables like charts, diagrams, stats, outlier sliders, & legend modifiers that
 are implemented in this document
 */


struct ConfigureReportView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @State var scoreValue: Float = 0.0
    
    /*
     The view has functionality to toggle sessions from the current session to past sessions
     using Core Data fetches & updating the var from fetch
     
     Here we store the days that coorespond to a session & enable toggling.
     */
    @State private var selectedSession: Session?
    @State private var savedSession: Bool = false
    @State private var toggleSession = 1 //The index to the sessionOptions Array
    @State var showPickSession = false //This controls the "calendar" symbol that allows activation of the pickSession view
    @State var isCompareOn = false
    @State var isShowingChartPopup = true
    
    let sessionOptions = ["Last Session", "Current Session"]
    
    //Dates updated when session picker gets opened, initilized with a simple array containing 4 example days.
    @State var dateText: String
    @State var selectedDateIndex: Int = 0
    let sessionDates: [Date] = [
        Date.now, //today
        Calendar.current.date(byAdding: .day, value: -1, to: Date.now)!, //Yesterday
        Calendar.current.date(byAdding: .day, value: -2, to: Date.now)!, //2 days ago
        Calendar.current.date(byAdding: .day, value: -3, to: Date.now)!  //3 days ago
    ]
    var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter
    }
    
    //When the user deletes a core data session, an overlay shows to confirm deletion
    //This activates the delete alert overlay
    @State private var showAlert: Bool = false
    
    
    /*
     Graph configuration bindings
     mean
     median
     deviation & variance
     
     calculated in upadate() and stored here to auto update the charts
     */
    
    @State private var meanString: String = "100%"
    @State private var meanVal: Int = 100
    @State private var medianString: String = "100%"
    @State private var medianVal: Int = 100
    @State private var deviationString: String = "0%"
    @State private var deviationVal: (standardDeviation: Float, variance: Float) = (100, 100)
    
    @State private var deviationValBar: (standardDeviation: Float, variance: Float) = (100, 100)
    @State private var prevDeviationValBar: (standardDeviation: Float, variance: Float) = (100, 100)
    @State private var medianValBar: Int = 100
    @State private var prevMedianValBar: Int = 100
    @State private var meanValBar: Int = 100
    @State private var prevMeanValBar: Int = 100
    
    @State private var deviationValScat: (standardDeviation: Float, variance: Float) = (100, 100)
    @State private var medianValScat: Int = 100
    @State private var meanValScat: Int = 100
    
    @State private var varianceString: String = "0%"
    @State private var varianceVal: Int = 100
    
    @State private var POLComp: Bool = false
    @State private var POLCompScat: Bool = false
    
    
    /*
     The core functionality of the checkbox configuration view
     The view is linked to the sessionViewModel, where bindings are stored & passed to outside this view (to the final configuration report).
     */
    
    let diagramTypes = ["Total Score", "Top Category Skipped", "Areas of Strength", "Bar Chart", "Scatter Plot", "Pie Chart", "Radar Chart", "Average/Mean", "Median", "Standard Deviation & Variance", "Weakest Categories"]
    
    var diagramStates: [String: Binding<Bool>] {
        [
            "Bar Chart": $sessionViewModel.barChartIsChecked,
            "Scatter Plot": $sessionViewModel.scatterChartIsChecked,
            "Pie Chart": $sessionViewModel.pieChartIsChecked,
            "Radar Chart": $sessionViewModel.radarChartIsChecked
            
        ]
    }
    
    
    /* The lastSession is initialized to values that get overwritten upon update()
     This is the "previous session" that the user can toggle to compare between two sessions
     */
    @State var lastSession: [ChartAndGraphModel] = [
        .init(category: "Reflexes", categoryPercentage: 38, color: .blue ),
        .init(category: "Stationary", categoryPercentage: 58, color: .green ),
        .init(category: "Locomotion", categoryPercentage: 35, color: .orange ),
        .init(category: "Movement", categoryPercentage: 55, color: .purple),
        .init(category: "Grasping", categoryPercentage: 35, color: .red),
        .init(category: "Motor Skills", categoryPercentage: 28,color: .teal),
        .init(category: "Visual Motor Integration", categoryPercentage: 28,color: .teal),
        .init(category: "Object Manipulation", categoryPercentage: 91, color: .yellow)
    ]
    
    //Similarly, here is the current session array (now loaded with real data).
    var currentSession: [ChartAndGraphModel]
    
    //Core data fetches the sessions when the view loads, and they are stored in this variable
    @State private var sessions: [Session] = []
    
    /*Chart Data
     In this implementation, each chart gets its own copy of the currently selected session
     Upon selecting a session, update() gets called
     and all of these variables are calculated, input, and displayed in the view
     */
    
    @State private var chartData: [ChartAndGraphModel]
    @State private var sortedChartData: [ChartAndGraphModel]
    
    //Each graph should have its own data set, so the user can change the subset of one graph without affecting another
    @State private var barData: [ChartAndGraphModel]
    @State private var barDataCompare: [ChartAndGraphModel] = []
    
    @State private var scatterData: [ChartAndGraphModel]
    @State private var scatterDataCompare: [ChartAndGraphModel] = []
    
    
    @State private var pieData: [ChartAndGraphModel]
    @State private var radarData: [ChartAndGraphModel]
    @State private var radarDataCompare: [ChartAndGraphModel]
    @State private var outlierMax: Double
    @State private var outlierMaxPercentage: Double
    
    //You might wonder why there are three outlier variables instead of just two for high and low outliers.
    /* Bar outlier settings
     There are three (3) variables for the outliers.
     Two of the variables can be easily saved in the session
     
     one to represent the lowest outliers to remove
     one to represent the top outliers to remove
     one to "flip" the top outliers so that the slider UI runs right to left instead of left to right (UI)
     */
    //Each chart gets its own copy using this strategy
    @State private var barOutliersHighFlipped: Double
    @State private var barOutliersHigh: Double
    @State private var barOutliersLow: Double
    
    @State private var barOutliersHighFlippedPercentage: Double
    @State private var barOutliersHighPercentage: Double
    @State private var barOutliersLowPercentage: Double
    
    @State private var scatterOutliersHighFlipped: Double
    @State private var scatterOutliersHigh: Double
    @State private var scatterOutliersLow: Double
    
    @State private var scatterOutliersHighFlippedPercentage: Double
    @State private var scatterOutliersHighPercentage: Double
    @State private var scatterOutliersLowPercentage: Double
    
    @State private var pieOutliersHighFlipped: Double
    @State private var pieOutliersHigh: Double
    @State private var pieOutliersLow: Double
    @State private var pieOutliersHighFlippedPercentage: Double
    @State private var pieOutliersHighPercentage: Double
    @State private var pieOutliersLowPercentage: Double
    
    @State private var radarOutliersHighFlipped: Double
    @State private var radarOutliersHigh: Double
    @State private var radarOutliersLow: Double
    @State private var radarOutliersHighFlippedPercentage: Double
    @State private var radarOutliersHighPercentage: Double
    @State private var radarOutliersLowPercentage: Double
    
    @State private var showOutlierHighBar: Bool = false
    @State private var showOutlierLowBar: Bool = false
    @State private var showOutlierHighScat: Bool = false
    @State private var showOutlierLowScat: Bool = false
    
    
    
    
    init(){
        //Fetch last session here
        
        //Set chartData to current session as default session
        //Core Data
        //
        //        self.currentSession = [
        //            .init(category: "Reflexes", categoryPercentage: 10, color: .blue ),
        //            .init(category: "Stationary", categoryPercentage: 68, color: .green ),
        //            .init(category: "Locomotion", categoryPercentage: 20, color: .orange ),
        //            .init(category: "Movement", categoryPercentage: 38, color: .purple),
        //            .init(category: "Grasping", categoryPercentage: 98, color: .red),
        //            .init(category: "Visual Motor Integration", categoryPercentage: 58,color: .teal),
        //            .init(category: "Object Manipulation", categoryPercentage: 77, color: .yellow)
        //        ]
        //For the current session, use real scores
        
        var scoresJSON: [Int] = []
        
        //Init the JSON with empty scores
        
        var completeScoreSet: [Int] = [0,0,0,0,0,0,0]
        
        
        
        scoresJSON = completeScoreSet
        self.currentSession = [
            .init(category: "Reflexes", categoryPercentage: scoresJSON[0], color: .blue ),
            .init(category: "Stationary", categoryPercentage: scoresJSON[1], color: .green ),
            .init(category: "Locomotion", categoryPercentage: scoresJSON[2], color: .orange ),
            .init(category: "Movement", categoryPercentage: scoresJSON[3], color: .purple),
            .init(category: "Grasping", categoryPercentage: scoresJSON[4], color: .red),
            
                .init(category: "Visual Motor Integration", categoryPercentage: scoresJSON[5],color: .teal),
            .init(category: "Object Manipulation", categoryPercentage: scoresJSON[6], color: .yellow)
        ]
        
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .short
        self.dateText = dateFormatter.string(from: Date.now)
        
        
        self.chartData = currentSession
        
        self.sortedChartData = currentSession.sorted { $0.categoryPercentage < $1.categoryPercentage}
        self.outlierMax = Double(Int(currentSession.count / 2))
        
        self.barData = currentSession
        self.barDataCompare = currentSession
        self.barOutliersHighFlipped = Double(Int(currentSession.count / 2))
        self.barOutliersHigh = 0.0
        self.barOutliersLow = 0.0
        self.outlierMaxPercentage = Double(50)
        
        self.barOutliersHighFlippedPercentage = Double(50)
        self.barOutliersLowPercentage = 0.0
        self.barOutliersHighPercentage = 0.0
        
        self.meanValBar = 100
        self.medianValBar = 100
        self.deviationValBar = (100,1000)
        
        self.scatterData = currentSession
        self.scatterDataCompare = currentSession
        self.scatterOutliersLow = 0.0
        self.scatterOutliersHigh = 0.0
        self.scatterOutliersHighFlipped = Double(Int(currentSession.count / 2))
        self.scatterOutliersHighFlippedPercentage = Double(50)
        self.scatterOutliersLowPercentage = 0.0
        self.scatterOutliersHighPercentage = 0.0
        
        self.pieData = currentSession
        self.pieOutliersLow = 0.0
        self.pieOutliersHigh = 0.0
        self.pieOutliersHighFlipped = Double(Int(currentSession.count / 2))
        self.pieOutliersHighFlippedPercentage = Double(50)
        self.pieOutliersLowPercentage = 0.0
        self.pieOutliersHighPercentage = 0.0
        
        self.radarData = currentSession
        self.radarDataCompare = currentSession
        self.radarOutliersLow = 0.0
        self.radarOutliersHigh = 0.0
        self.radarOutliersHighFlipped = Double(Int(currentSession.count / 2))
        self.radarOutliersHighFlippedPercentage = Double(50)
        self.radarOutliersLowPercentage = 0.0
        self.radarOutliersHighPercentage = 0.0
        
    }
    
    //Using the JSON method to get scores (METAL)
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
//                    print("Scores from JSON")
//                    print(scores)
                    
                    if manualScores == .low {
                        return [70,77,75,85,70,84,83]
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
    
    func getScoresFromModel() -> [Int]{
        
        
        var completeScoreSet: [Int] = [0,0,0,0,0,0,0]
        
        for (key, value) in sessionViewModel.scores {
            let percentage: Int = Int(Float(value) / Float(sessionViewModel.categoryCount[key]!) * 100)
            if key == "Reflex"{
                completeScoreSet[0] = percentage
            } else if key == "Stationary"{
                completeScoreSet[1] = percentage
            } else if key == "Locomotion"{
                completeScoreSet[2] = percentage
            } else if key == "Movement"{
                completeScoreSet[3] = percentage
            } else if key == "Grasping"{
                completeScoreSet[4] = percentage
            } else if key == "Visual Motor Integration"{
                completeScoreSet[5] = percentage
            } else if key == "Object manipulation"{
                completeScoreSet[6] = percentage
            } else {
                print("Unknown category from model -> configReportView \(key)")
            }
        }
        
        //        print("Scores from model")
        //        print(completeScoreSet)
        return completeScoreSet
    }
    
    func SaveFromModelToJSON(){
        
        
        var completeScoreSet: [Int] = [0,0,0,0,0,0,0]
        
        for (key, value) in sessionViewModel.scores {
            let percentage: Int = Int(Float(value) / Float(sessionViewModel.categoryCount[key]!) * 100)
            if key == "Reflex"{
                completeScoreSet[0] = percentage
            } else if key == "Stationary"{
                completeScoreSet[1] = percentage
            } else if key == "Locomotion"{
                completeScoreSet[2] = percentage
            } else if key == "Movement"{
                completeScoreSet[3] = percentage
            } else if key == "Grasping"{
                completeScoreSet[4] = percentage
            } else if key == "Visual Motor Integration"{
                completeScoreSet[5] = percentage
            } else if key == "Object manipulation"{
                completeScoreSet[6] = percentage
            } else {
                print("Unknown category from model -> configReportView")
            }
        }
        let documentsURL = try! FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
        
        // Append the file name "session.json" to the documents directory URL
        let fileURL = documentsURL.appendingPathComponent("session.json")
        do {
            // Load JSON data from the file
            let jsonData = try Data(contentsOf: fileURL)
            
            // Decode JSON data into a dictionary
            var jsonObject = try JSONSerialization.jsonObject(with: jsonData, options: []) as! [String: Any]
            
            
            // Update the "scores" entry in the JSON object
            jsonObject["scores"] = completeScoreSet
            
            // Encode the updated JSON object back to data
            let updatedJsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
            
            // Write the updated JSON data back to the file
            try updatedJsonData.write(to: fileURL)
        } catch {
            print("Error: \(error)")
        }
        
        
        
        
    }
    
    //Using the JSON method to get previous scores
    func getPreviousScoresFromJSON() -> [Int]?{
        if let url = Bundle.main.url(forResource: "previousSession", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                //Parse the JSON data
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    // Extract "Scores" array from JSOn
                    if let scores = json["scores"] as? [Int] {
                        //                        print("Get previous scores from JSON")
                        //                        print("\(scores)")
                        return scores
                    }
                }
            } catch {
                print("Error loading JSON: \(error)")
            }
        }
        return nil
    }
    
    func getLowestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        return lowest
        
    }
    func getLowestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        
        var lowest:Int = 100
        for score in scores{
            if score < lowest {
                lowest = score
            }
        }
        
        while(lowest % 10 != 0){
            lowest-=1
        }
        
        return lowest
        
    }
    
    func getHighestScore() -> Int {
        let scores = getScoresFromJSON()!
        
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        return highest
        
    }
    
    func getHighestScoreRound() -> Int {
        let scores = getScoresFromJSON()!
        
        var highest:Int = 0
        for score in scores{
            if score > highest {
                highest = score
            }
        }
        
        while(highest%10 != 0) {
            highest += 1
        }
        
        return highest
        
    }
    /* updateChart()
     Here is the most used function in this view
     updateCharts() calculates new data for each of the charts when any are configured.
     it is also used in the initialize function to change any placeholder data with data from the actual session
     */
    
    func updateCharts() {
        //Core Data
        //        if toggleSession == 0{
        //            self.chartData = lastSession
        //        } else if toggleSession == 1 {
        //            self.chartData = currentSession
        //        } else {
        //            //Unconfigured Data Selection
        //        }
        //JSON
        
        var scoresJSON: [Int] = getScoresFromJSON()!

        //var scoresJSON: [Int] = getScoresFromModel()
        
        
        var modelCurrentSession: [ChartAndGraphModel] = [
            .init(category: "Reflexes", categoryPercentage: scoresJSON[0], color: .blue ),
            .init(category: "Stationary", categoryPercentage: scoresJSON[1], color: .green ),
            .init(category: "Locomotion", categoryPercentage: scoresJSON[2], color: .orange ),
            .init(category: "Movement", categoryPercentage: scoresJSON[3], color: .purple),
            .init(category: "Grasping", categoryPercentage: scoresJSON[4], color: .red),
            .init(category: "Visual Motor Integration", categoryPercentage: scoresJSON[5],color: .teal),
            .init(category: "Object Manipulation", categoryPercentage: scoresJSON[6], color: .yellow)
        ]
        
        if toggleSession == 0{
            self.chartData = lastSession
        } else if toggleSession == 1 {
            self.chartData = modelCurrentSession
        } else {
            //Unconfigured Data Selection
        }
        
        self.meanVal = Int(calculateMean(session: self.chartData))
        self.meanString = "\(Int(meanVal))%"
        
        self.medianVal = Int(calculateMedian(session: self.chartData))
        self.medianString = "\(medianVal)%"
        
        self.deviationVal = calculateStandardDeviation(session: self.chartData)
        self.varianceString = "\(Int(deviationVal.variance))%"
        
        
        self.sortedChartData = chartData.sorted { $0.categoryPercentage < $1.categoryPercentage}
        self.outlierMax = Double(Int(chartData.count / 2))
        
        self.barData = []
        for data in chartData {
            //Remove both upper and lower outliers using the sortedChartData
            if(data.categoryPercentage >= Int(barOutliersLowPercentage) && data.categoryPercentage <= Int(100 - barOutliersHighPercentage)) {
                barData.append(data)
            }
            
        }
        
        self.barDataCompare = []
        
        for data in lastSession {
            barDataCompare.append(data)
        }
        

        //barData = [93, 98, 95, 98, 95, 100, 73]

        
        self.meanValBar = Int(calculateMean(session: barData))
        self.medianValBar = Int(calculateMedian(session: barData))
        self.deviationValBar = calculateStandardDeviation(session: barData)
        self.deviationString = "\(Int(deviationValBar.standardDeviation))%"
        
        self.scatterData = []
        for data in chartData {
            //Remove both upper and lower outliers using the sortedChartData
            if(data.categoryPercentage >= Int(scatterOutliersLowPercentage) && data.categoryPercentage <= Int(100 - scatterOutliersHighPercentage)) {
                scatterData.append(data)
            }
            
        }
        self.meanValScat = Int(calculateMean(session: scatterData))
        self.medianValScat = Int(calculateMedian(session: scatterData))
        self.deviationValScat = calculateStandardDeviation(session: scatterData)
        
        
        self.scatterDataCompare = []
        
        for data in lastSession {
            scatterDataCompare.append(data)
        }
        
        
        self.pieData = []
        for data in chartData {
            //Remove both upper and lower outliers using the sortedChartData
            if(data.categoryPercentage >= Int(pieOutliersLowPercentage) && data.categoryPercentage <= Int(100 - pieOutliersHighPercentage)) {
                pieData.append(data)
            }
            
        }
        
        var previousData = getPreviousScoresFromJSON()!
        for index in 0..<pieData.count {
            pieData[index].previousCategoryPercentage = previousData[index]
        }
        
        self.prevMeanValBar = Int(calculatePreviousMean(session: pieData))
        self.prevMedianValBar = Int(calculatePreviousMedian(session: pieData))
        self.prevDeviationValBar = calculatePreviousStandardDeviation(session: pieData)
        
        self.radarData = []
        for data in chartData {
            //Remove both upper and lower outliers using the sortedChartData
            if(data.categoryPercentage >= Int(radarOutliersLowPercentage) && data.categoryPercentage <= Int(100 - radarOutliersHighPercentage)) {
                radarData.append(data)
            }
            
        }
        
        self.radarDataCompare = []
        
        
        for data in lastSession {
            radarDataCompare.append(data)
        }
        
        lowestScoreExact = getLowestScore()
        highestScoreExact = getHighestScore()
        lowestScore = getLowestScoreRound()
        highestScore = getHighestScoreRound()
        //Data for charts updated
    }
    /*Calculation fns for update()
     mean, median, std. dev.
     */
    
    func calculateMean(session: [ChartAndGraphModel]) -> Float{
        guard !session.isEmpty else {
            //Session empty
            return 0.0
        }
        
        let sum = session.reduce(0.0) { $0 + Double($1.categoryPercentage) }
        
        return Float(sum) / Float(session.count)
    }
    
    func calculatePreviousMean(session: [ChartAndGraphModel]) -> Float{
            guard !session.isEmpty else {
                //Session empty
                return 0.0
            }
            
            let sum = session.reduce(0.0) { $0 + Double($1.previousCategoryPercentage) }
            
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
    
    
    func calculatePreviousMedian(session: [ChartAndGraphModel]) -> Float {
            guard !session.isEmpty else {
                return 0.0
            }
            
            let sortedData = session.sorted{ $0.previousCategoryPercentage < $1.previousCategoryPercentage }
            let count = sortedData.count
            
            if count % 2 == 0 {
                //Return the average of the two middle values
                let middle1 = sortedData[count / 2 - 1].previousCategoryPercentage
                let middle2 = sortedData[count / 2].previousCategoryPercentage
                return Float((middle1 + middle2)) / 2.0
            } else {
                //Return the middle value
                return Float(sortedData[count / 2].previousCategoryPercentage)
            }
            
        }
    
    
    func calculateStandardDeviation(session: [ChartAndGraphModel]) -> (standardDeviation: Float, variance: Float) {
        guard !session.isEmpty else {
            return (0.0, 0.0)
        }
        
        let n = Float(session.count)
        let mean = session.reduce(0.0) { $0 + Float($1.categoryPercentage) } / n
        
        let sumOfSquaredDifferences = session.reduce(0.0) { sum, model in
            let difference = Float(model.categoryPercentage) - mean
            return sum + Double(difference * difference)
        }
        
        let variance = Float(sumOfSquaredDifferences) / n
        let standardDeviation = sqrt(variance)
        
        
        return (standardDeviation, variance)
    }
    
    
    func calculatePreviousStandardDeviation(session: [ChartAndGraphModel]) -> (standardDeviation: Float, variance: Float) {
            guard !session.isEmpty else {
                return (0.0, 0.0)
            }
            
            let n = Float(session.count)
            let mean = session.reduce(0.0) { $0 + Float($1.previousCategoryPercentage) } / n
            
            let sumOfSquaredDifferences = session.reduce(0.0) { sum, model in
                let difference = Float(model.previousCategoryPercentage) - mean
                return sum + Double(difference * difference)
            }
            
            let variance = Float(sumOfSquaredDifferences) / n
            let standardDeviation = sqrt(variance)
            
            
            return (standardDeviation, variance)
        }
    
    //After we select a session, we have to get the session *out* of core data and *into* the state variable
    //So that all the views can update live
    //This function simply sets a array up with new values from the CoreData selected session ManagedObject
    func loadSelectedSession(){
        
        let scores = getPreviousScoresFromJSON()!
        
        //Core Data
        //        let newLastSession: [ChartAndGraphModel] = [
        //            .init(category: "Reflexes", categoryPercentage: Int(selectedSession?.reflexScore ?? 0), color: .blue ),
        //            .init(category: "Stationary", categoryPercentage: Int(selectedSession?.stationaryScore ?? 0), color: .green ),
        //            .init(category: "Locomotion", categoryPercentage: Int(selectedSession?.locomotionScore ?? 0), color: .orange ),
        //            .init(category: "Movement", categoryPercentage: Int(selectedSession?.movementScore ?? 0), color: .purple),
        //            .init(category: "Grasping", categoryPercentage: Int(selectedSession?.graspingScore ?? 0), color: .red),
        //            .init(category: "Visual Motor Integration", categoryPercentage: Int(selectedSession?.visualMotorIntegrationScore ?? 0),color: .teal),
        //            .init(category: "Object Manipulation", categoryPercentage: Int(selectedSession?.largeObjectManipulationScore ?? 0), color: .yellow)
        //        ]
        //
        let newLastSession: [ChartAndGraphModel] = [
            .init(category: "Reflexes", categoryPercentage: Int(scores[0] ?? 0), color: .blue ),
            .init(category: "Stationary", categoryPercentage: Int(scores[1] ?? 0), color: .green ),
            .init(category: "Locomotion", categoryPercentage: Int(scores[2] ?? 0), color: .orange ),
            .init(category: "Movement", categoryPercentage: Int(scores[3] ?? 0), color: .purple),
            .init(category: "Grasping", categoryPercentage: Int(scores[4] ?? 0), color: .red),
            .init(category: "Visual Motor Integration", categoryPercentage: Int(scores[5] ?? 0),color: .forestGreen),
            .init(category: "Object Manipulation", categoryPercentage: Int(scores[6] ?? 0), color: .yellow)
        ]
        
        
        self.lastSession = newLastSession
        updateCharts()
    }
    
    @State private var compare = false
    @State private var POLin = 100
    @State private var POLin1 = 0
    
    @State private var POLinScat = 100
    @State private var POLin1Scat = 0
    
    @State private var POLcomp = false
    @State private var POLcompScat = false
    @State private var timer: Timer? = nil
    
    @State private var isShowingPopup = false
    @State private var isMagnified = true
    @State private var isMagnifiedPopup = false
    @State private var magnifiedPopupCount: Int = 0
    @State private var magnifiedPopupCountScat: Int = 0
    
    @State private var lowestScore: Int = 0 //These are rounded values
    @State private var highestScore: Int = 0
    @State private var lowestScoreExact: Int = 0 //These are exact
    @State private var highestScoreExact: Int = 0
    
    var body: some View {
        
        ZStack {
            Color.white.ignoresSafeArea()
            VStack{
                HStack{
                    
                    Button(action: { showPickSession.toggle() }, label: {
                        Image(systemName: "calendar")
                        
                    })
                    .padding([.leading])
                    
                    Picker("Session", selection: $toggleSession) {
                        ForEach(0..<sessionOptions.count, id: \.self) { index in
                            
                            if index == 0 {
                                if(selectedSession != nil) {
                                    
                                    if(selectedSession != nil && selectedSession?.session_date != nil){
                                        Text("Session on \(selectedSession!.session_date!, style: .date)")
                                            .tag(index)
                                    } else {
                                        Text("Select a session")
                                            .tag(index)
                                    }
                                    
                                } else {
                                    Text("Session on \(dateText)")
                                        .tag(index)
                                }
                            } else if index == 1{
                                Text("Current Session")
                                    .tag(index)
                            } else {
                                //Unknwon session
                            }
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.leading)
                    
                    .onAppear(){
                        updateCharts()
                        
                        //Fixes a bug where the Session isn't loaded in memory
                        if(savedSession == false) {
                            let tmp = Session(context:viewContext)
                            //Find account from login
                            tmp.account_ID = UUID()
                            
                            //Find child_profile from view model
                            tmp.child_profile_ID = UUID()
                            
                            //Create new session ID
                            tmp.session_ID = UUID()
                            
                            tmp.visualMotorIntegrationScore = Int32(self.currentSession.first { $0.category == "Reflexes"}?.categoryPercentage ?? 0)
                            tmp.stationaryScore = Int32(self.currentSession.first { $0.category == "Stationary"}?.categoryPercentage ?? 0)
                            tmp.movementScore = Int32(self.currentSession.first { $0.category == "Movement"}?.categoryPercentage ?? 0)
                            tmp.reflexScore = Int32(self.currentSession.first { $0.category == "Reflexes"}?.categoryPercentage ?? 0)
                            tmp.locomotionScore = Int32(self.currentSession.first { $0.category == "Locomotion"}?.categoryPercentage ?? 0)
                            tmp.largeObjectManipulationScore = Int32(self.currentSession.first { $0.category == "Object Manipulation"}?.categoryPercentage ?? 0)
                            tmp.graspingScore = Int32(self.currentSession.first { $0.category == "Grasping"}?.categoryPercentage ?? 0)
                            tmp.session_date = Date.now
                            
                            tmp.barChartIsChecked = true
                            tmp.scatterChartIsChecked = true
                            tmp.pieChartIsChecked = true
                            tmp.radarChartIsChecked = true
                            
                            do {
                                try viewContext.save()
                                viewContext.delete(tmp)
                                try viewContext.save()
                            } catch {
                                let err = error as NSError
                                self.savedSession = false
                                print("Unresolved error, could not save: \(err)")
                                //fatalError("Unresolved error \(err)")
                            }
                        }
                        
                        do {
                            try viewContext.save()
                            
                        } catch {
                            let err = error as NSError
                            print("Unresolved error, could not save: \(err)")
                            //fatalError("Unresolved error \(err)")
                        }
                    }
                    .onChange(of: toggleSession){ newValue in
                        if(toggleSession == 0){
                            $sessionViewModel.strengthIsChecked.wrappedValue = false
                        }
                        updateCharts()
                    }
                    
                    Button(savedSession ? "Session Saved" : "Save Session"){
                        
                        if(savedSession == false) {
                            let newSession = Session(context:viewContext)
                            //Find account from login
                            newSession.account_ID = UUID()
                            
                            //Find child_profile from view model
                            newSession.child_profile_ID = UUID()
                            
                            //Create new session ID
                            newSession.session_ID = UUID()
                            
                            newSession.visualMotorIntegrationScore = Int32(self.currentSession.first { $0.category == "Reflexes"}?.categoryPercentage ?? 0)
                            newSession.stationaryScore = Int32(self.currentSession.first { $0.category == "Stationary"}?.categoryPercentage ?? 0)
                            newSession.movementScore = Int32(self.currentSession.first { $0.category == "Movement"}?.categoryPercentage ?? 0)
                            newSession.reflexScore = Int32(self.currentSession.first { $0.category == "Reflexes"}?.categoryPercentage ?? 0)
                            newSession.locomotionScore = Int32(self.currentSession.first { $0.category == "Locomotion"}?.categoryPercentage ?? 0)
                            newSession.largeObjectManipulationScore = Int32(self.currentSession.first { $0.category == "Object Manipulation"}?.categoryPercentage ?? 0)
                            newSession.graspingScore = Int32(self.currentSession.first { $0.category == "Grasping"}?.categoryPercentage ?? 0)
                            newSession.session_date = Date.now
                            
                            newSession.barChartIsChecked = true
                            newSession.scatterChartIsChecked = true
                            newSession.pieChartIsChecked = true
                            newSession.radarChartIsChecked = true
                            
                            do {
                                try viewContext.save()
                                self.savedSession = true
                            } catch {
                                let err = error as NSError
                                self.savedSession = false
                                print("Unresolved error, could not save: \(err)")
                                //fatalError("Unresolved error \(err)")
                            }
                        }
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
                            .font(.subheadline)
                            .foregroundColor(Color.gray)
                            .multilineTextAlignment(.center)
                            .frame(width: 600)
                        
                        diagrams
                        charts
                        
                    }
                    
                }
                
            }
            
            //Overlay layer
            //to do: device rotation
            if(showPickSession){
                
                ZStack{
                    pickSession(selectedDateIndex: $selectedDateIndex, showPickSession: $showPickSession, size: CGSize(width: 300, height: 500), showAlert: $showAlert, sessionDates: sessionDates, selectedSession: $selectedSession, toggleSession: $toggleSession)
                        .onChange(of: selectedSession){ newVal in
                            
                            let scores = getPreviousScoresFromJSON()!
                            
                            
                            //Core Data
                            
                            //                            let newLastSession: [ChartAndGraphModel] = [
                            //                                .init(category: "Reflexes", categoryPercentage: Int(selectedSession!.reflexScore), color: .blue ),
                            //                                .init(category: "Stationary", categoryPercentage: Int(selectedSession!.stationaryScore), color: .green ),
                            //                                .init(category: "Locomotion", categoryPercentage: Int(selectedSession!.locomotionScore), color: .orange ),
                            //                                .init(category: "Movement", categoryPercentage: Int(selectedSession!.movementScore), color: .purple),
                            //                                .init(category: "Grasping", categoryPercentage: Int(selectedSession!.graspingScore), color: .red),
                            //                                .init(category: "Visual Motor Integration", categoryPercentage: Int(selectedSession!.visualMotorIntegrationScore),color: .teal),
                            //                                .init(category: "Object Manipulation", categoryPercentage: Int(selectedSession!.largeObjectManipulationScore), color: .yellow)
                            //                            ]
                            
                            
                            //JSON
                            let newLastSession: [ChartAndGraphModel] = [
                                .init(category: "Reflexes", categoryPercentage: Int(scores[0] ?? 0), color: .blue ),
                                .init(category: "Stationary", categoryPercentage: Int(scores[1] ?? 0), color: .green ),
                                .init(category: "Locomotion", categoryPercentage: Int(scores[2] ?? 0), color: .orange ),
                                .init(category: "Movement", categoryPercentage: Int(scores[3] ?? 0), color: .purple),
                                .init(category: "Grasping", categoryPercentage: Int(scores[4] ?? 0), color: .red),
                                .init(category: "Motor Skills", categoryPercentage: Int(scores[5] ?? 0),color: .forestGreen),
                                .init(category: "Visual Motor Integration", categoryPercentage: Int(scores[6] ?? 0),color: .teal),
                                .init(category: "Object Manipulation", categoryPercentage: Int(scores[0] ?? 0), color: .yellow)
                            ]
                            
                            
                            self.lastSession = newLastSession
                            updateCharts()
                        }
                }
            }
            
        }.onAppear(){
            do {
                let fetchRequest: NSFetchRequest<Session> = Session.fetchRequest()
                let sortDescriptor = NSSortDescriptor(key: "session_date", ascending: true)
                fetchRequest.sortDescriptors = [sortDescriptor]
                sessions = try viewContext.fetch(fetchRequest)
                
                
                if sessions.isEmpty == false {
                    selectedSession = sessions.first
                } else {
                    selectedSession = nil
                }
                
                self.loadSelectedSession()
                
            } catch {
                print("Error fetching sessions")
            }
            
            /* Both of these fetch sessions use the helper functions in the Model */
            //print(sessionViewModel.getSessionIDsWithFetchedProperties(date: Date.now))  //Use on-device Core-Data store
            //print(sessionViewModel.getSessionIDsWithDate(date: Date.now)) //Use with multiple persistent stores
            
            
        }
    }
}

/*
 There are three available Rangle sliders for use with outlier sliders
 RangeSliderPercentage is currently the selected view for all the current charts
 */
struct RangeSlider: View {
    @Binding var lowerOutliers: Double
    @Binding var upperOutliers: Double
    @Binding var flippedUpperOutliers: Double //set to maxOutliers
    var range: ClosedRange<Double>
    
    
    var body: some View {
        HStack {
            Text("Remove lowest: \(Int(lowerOutliers))")
            Slider(value: $lowerOutliers, in: range, step: 1)
            Slider(value: $flippedUpperOutliers, in: range, step: 1)
                .onChange(of: flippedUpperOutliers){ newVal in
                    upperOutliers = range.upperBound - flippedUpperOutliers
                }
            
            Text("Remove highest: \(Int(upperOutliers))")
        }
    }
}

//
struct RangeSliderNoText: View {
    @Binding var lowerOutliers: Double
    @Binding var upperOutliers: Double
    @Binding var flippedUpperOutliers: Double //set to maxOutliers
    var range: ClosedRange<Double>
    
    
    var body: some View {
        HStack {
            Text("\(Int(lowerOutliers))")
            Slider(value: $lowerOutliers, in: range, step: 1)
            Slider(value: $flippedUpperOutliers, in: range, step: 1)
                .onChange(of: flippedUpperOutliers){ newVal in
                    upperOutliers = range.upperBound - flippedUpperOutliers
                }
            
            Text("\(Int(upperOutliers))")
        }
    }
}


struct RangeSliderPercentage: View {
    @Binding var lowerOutliers: Double
    @Binding var upperOutliers: Double
    @Binding var flippedUpperOutliers: Double //set to maxOutliers
    var range: ClosedRange<Double>
    
    
    var body: some View {
        HStack {
            Text("\(Int(lowerOutliers))%")
            Slider(value: $lowerOutliers, in: range, step: 1)
            Slider(value: $flippedUpperOutliers, in: range, step: 1)
                .onChange(of: flippedUpperOutliers){ newVal in
                    upperOutliers = range.upperBound - flippedUpperOutliers
                }
            
            Text("\(Int(100 - upperOutliers))%")
        }
    }
}

//End Outlier Sliders

/*
 Core Data Views
 */


//UIKit has an easy to use blur view available, so it is used instead of SwiftUI's view modifier.
//The SwiftUI view doesn't seem to currently capture the background the way UIKIt's offerings does.

struct blurView: UIViewRepresentable {
    var style: UIBlurEffect.Style
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        let blurEffect = UIBlurEffect(style: style)
        let blurView = UIVisualEffectView(effect: blurEffect)
        return blurView
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: style)
    }
}

/* Pick Session
 This view allows the client to pick a Core Data Session that is persisently stored to disk
 It also allows deletion of sessions with a configuration prompt for
 added confirmation.
 */

struct pickSession: View {
    //View CoreData context used in this case
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \Session.session_date!, ascending: false)], animation: .default) var sessions: FetchedResults<Session>
    
    @Binding var selectedDateIndex: Int
    @Binding var showPickSession:Bool
    let pointTapped: CGPoint = CGPoint(x: 50, y: 50)
    let size: CGSize
    
    var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter
    }
    
    
    @Binding var showAlert:Bool
    
    let sessionDates: [Date]
    @State var deleteSession: Session?
    
    @Binding var selectedSession: Session?
    @Binding var toggleSession: Int
    
    init(selectedDateIndex: Binding<Int>, showPickSession: Binding<Bool>, size: CGSize, showAlert: Binding<Bool>, sessionDates: [Date], selectedSession: Binding<Session?>, toggleSession: Binding<Int>){
        
        
        self._selectedDateIndex = selectedDateIndex
        self._showPickSession = showPickSession
        self.size = size
        self._showAlert = showAlert
        self.sessionDates = sessionDates
        self._selectedSession = selectedSession
        self._toggleSession = toggleSession
        
    }
    
    var body: some View {
        ZStack {
            blurView(style: .prominent)
                .frame(width: size.width, height: size.height)
            
            VStack{
                HStack {
                    HStack{
                        Button(action: {
                            showPickSession = false
                        }) {
                            Text("Close")
                                .padding()
                        }
                    }
                    Text("Saved Sessions")
                        .font(.system(size: 15.0))
                        .padding()
                    Spacer()
                }
                List {
                    ForEach(sessions, id: \.self) { session in
                        Text("Neuroleap Engineer's session with child_zero on \(session.session_date ?? Date.now, style: .date)")
                            .font(.system(size: 15.0))
                            .padding()
                            .onTapGesture(){
                                selectedSession = session
                                toggleSession = 0
                            }
                            .swipeActions() {
                                Button() {
                                    deleteSession = session
                                    self.showAlert = true
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                        .backgroundStyle(.red)
                                        .foregroundStyle(.red)
                                }
                            }
                        
                    }
                    
                }
                .listStyle(InsetGroupedListStyle())
                
                Spacer()
            }
            
            //The alert is overlaid atop the sesssion picker
            //And only shown if showAlert is set to true
            if(showAlert) {
                ZStack{
                    blurView(style: .regular)
                    VStack{
                        Spacer()
                        HStack{
                            Spacer()
                            Text("Are you sure you want to delete the session on \(deleteSession!.session_date ?? Date.now, style: .date)?")
                            Spacer()
                        }
                        Spacer()
                        Divider()
                        HStack{
                            
                            HStack{
                                Spacer()
                                Text("Cancel")
                                Spacer()
                            }
                            .padding([.top], 5)
                            .padding([.bottom], 10)
                            
                            .contentShape(Rectangle())
                            .onTapGesture{
                                //print("Don't delete")
                                self.showAlert = false
                            }
                            
                            Rectangle()
                                .frame(width: 1, height: 25)
                                .foregroundStyle(Color.gray)
                            HStack{
                                Spacer()
                                Text("Delete")
                                    .foregroundStyle(.red)
                                Spacer()
                            }
                            .padding([.top], 5)
                            .padding([.bottom], 10)
                            .contentShape(Rectangle())
                            .onTapGesture{
                                
                                viewContext.delete(deleteSession!)
                                try! viewContext.save()
                                
                                self.showAlert = false
                                
                            }
                        }
                        //.padding(.bottom,10)
                    }
                }
                .frame(width: size.width - 50, height: size.width / 2)
                .clipShape(RoundedRectangle(cornerSize: CGSize(width: 15, height: 15)))
                .shadow(radius: 1)
                
                
            }
        }
        .cornerRadius(15)
        .frame(width: size.width, height: size.height)
        .offset(CGSize(width: (-1 * UIScreen.main.bounds.width / 2 + (size.width / 2)) + (60) , height: -1 * UIScreen.main.bounds.height / 2 + (size.height  / 2) + (60)))
        .onAppear(){
            
            /*
             Uncomment these lines to *manually* save a new account
             */
            /*
             let newAccount = Account(context:viewContext)
             newAccount.id = UUID()
             newAccount.firstName = "Engineer@neuroleap"
             
             do {
             try viewContext.save()
             } catch {
             let nsError = error as NSError
             fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
             }
             */
            
            /*
             Uncomment these lines to *manually* save a new session
             */
            /*
             do {
             try viewContext.fetch(Session.fetchRequest())
             //print("Number of sessions: \(sessions.count)")
             } catch{
             print("Error fetching sessions")
             }
             
             print("Save a session")
             let newSession = Session(context:viewContext)
             //Find account from login
             newSession.account_ID = UUID()
             
             //Find child_profile from view model
             newSession.child_profile_ID = UUID()
             
             //Create new session ID
             newSession.session_ID = UUID()
             
             newSession.visualMotorIntegrationScore = 56
             newSession.stationaryScore = 55
             newSession.movementScore = 44
             newSession.reflexScore = 28
             newSession.locomotionScore = 29
             newSession.largeObjectManipulationScore = 52
             newSession.graspingScore = 58
             
             let calendar = Calendar.current
             var dateComponents = DateComponents()
             dateComponents.year = 2023
             dateComponents.month = 11
             dateComponents.day = 7
             
             
             
             newSession.session_date = calendar.date(from: dateComponents)
             
             newSession.barChartIsChecked = true
             newSession.scatterChartIsChecked = true
             newSession.pieChartIsChecked = false
             newSession.radarChartIsChecked = false
             
             do {
             try viewContext.save()
             } catch {
             let err = error as NSError
             fatalError("Unresolved error \(err)")
             }
             
             */
            
        }
    }
}


extension ConfigureReportView {
    var nextButton: some View {
        HStack {
            Spacer().frame(maxWidth: 600)
            NavigationLink(destination: Text("Report Menu")) {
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
            
            /*
             Bar Chart
             
             supports:
             compare
             Average/Mean
             Median
             Std Dev & varience
             outlier selection
             Legend
             Legend modifications
             
             
             */
            
            if sessionViewModel.barChartIsChecked {
                barChart
                    .onChange(of: barOutliersHighPercentage) { newVal in
                        showOutlierHighBar = true
                        
                        timer?.invalidate()
                        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                            withAnimation(.easeOut){
                                showOutlierHighBar = false
                                showOutlierLowBar = false
                                
                            }
                        }
                        
                    }
                    .onChange(of: barOutliersLowPercentage) { newVal in
                        showOutlierLowBar = true
                        
                        timer?.invalidate()
                        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                            withAnimation(.easeOut){
                                showOutlierLowBar = false
                                showOutlierHighBar = false
                                
                            }
                        }
                        
                    }
                    .onChange(of: [barOutliersLow, barOutliersHigh]){ newval in
                        updateCharts()
                    }
                    .onChange(of: [barOutliersLowPercentage, barOutliersHighPercentage]){ newval in
                        updateCharts()
                    }
                    .onAppear(){
                        SaveFromModelToJSON()
                        getScoresFromModel()
                    }
                
                
            }
            /*
             Scatter Chart
             
             supports:
             Average/Mean
             Median
             Std Dev & varience
             outlier selection
             Legend
             Legend modifications
             
             
             */
            
            
            if sessionViewModel.scatterChartIsChecked {
                VStack{
                    scatterChart
                        .frame(width: UIScreen.main.bounds.width * ( 2 / 3) )
                        .onChange(of: [scatterOutliersLow, scatterOutliersHigh]){ newval in
                            updateCharts()
                        }
                        .onChange(of: scatterOutliersHighPercentage) { newVal in
                            showOutlierHighScat = true
                            timer?.invalidate()
                            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                                withAnimation(.easeOut){
                                    showOutlierHighScat = false
                                    showOutlierLowScat = false
                                }
                            }
                            
                            POLinScat = 100 - Int(scatterOutliersHighPercentage)
                            
                            
                        }
                        .onChange(of: scatterOutliersLowPercentage) { newVal in
                            showOutlierLowScat = true
                            
                            timer?.invalidate()
                            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                                withAnimation(.easeOut){
                                    showOutlierLowScat = false
                                    showOutlierHighScat = false
                                }
                            }
                            
                            POLin1Scat = Int(scatterOutliersLowPercentage)
                            
                        }
                        .onChange(of: [scatterOutliersLowPercentage, scatterOutliersHighPercentage]){ newval in
                            updateCharts()
                        }
                    
                }
            }
            
            
            /*
             Pie Chart
             
             supports:
             outlier selection
             Legend
             
             
             */
            
            if sessionViewModel.pieChartIsChecked{
                HStack{
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color(red: 0.9, green: 0.9, blue: 0.9))
                            .frame(width: UIScreen.main.bounds.width - 50, height: (UIScreen.main.bounds.width + 150))
                        VStack(alignment: .leading) {
                            
                            Spacer()
                            let textPadding: CGFloat = 50
                            
                            Rectangle()
                                .foregroundStyle(.clear)
                                .frame(height: 20)
                            
                            ZStack(alignment: .leading) {
                                
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(Color(.clear))
                                    .frame(width: UIScreen.main.bounds.width - 50, height: 130)
                                
                                VStack(alignment: .leading) {
                                    Text("Statistics:")
                                        .font(.title2.bold())
                                        .padding(.leading, textPadding)
                                    
                                    
                                    
                                    if(sessionViewModel.averageMeanIsChecked){
                                        HStack {
                                            if(isCompareOn){
                                                Text("Prev Mean: \(Int(prevMeanValBar))%")
                                                    .bold()
                                                    .foregroundColor(.black)
                                                Circle()
                                                    .fill(Color(.white))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.white)
                                            } else {
                                                Text("Mean: \(Int(meanValBar))%")
                                                    .bold()
                                                    .foregroundColor(.black)
                                                Circle()
                                                    .fill(Color(.white))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.white)
                                            }
                                        }.padding(.leading, textPadding)
                                    }
                                    if(sessionViewModel.medianIsChecked){
                                        HStack {
                                            if(isCompareOn){
                                                Text("Prev Median: \(Int(prevMedianValBar))%")
                                                    .bold()
                                                    .foregroundColor(.gray)
                                                Circle()
                                                    .fill(Color(.gray))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.gray)
                                            } else {
                                                Text("Median: \(Int(medianValBar))%")
                                                    .bold()
                                                    .foregroundColor(.gray)
                                                Circle()
                                                    .fill(Color(.gray))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.gray)
                                            }
                                        }.padding(.leading, textPadding)
                                    }
                                    if(sessionViewModel.stdDeviationIsChecked){
                                        HStack {
                                            if(isCompareOn){
                                                Text("Prev Standard \nDeviation: \(Int(prevDeviationValBar.standardDeviation))%")
                                                    .bold()
                                                    .foregroundColor(.black)
                                                Circle()
                                                    .fill(Color(.black))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.black)
                                            } else {
                                                Text("Standard \nDeviation: \(Int(deviationValBar.standardDeviation))%")
                                                    .bold()
                                                    .foregroundColor(.black)
                                                Circle()
                                                    .fill(Color(.black))
                                                    .frame(width: 20, height: 20)
                                                //                                        Rectangle()
                                                //                                            .frame(width: 50, height: 2)
                                                //                                            .foregroundStyle(.black)
                                            }
                                        }.padding(.leading, textPadding)
                                    }
                                }
                            }
                            Spacer()
                            
                            ZStack {
                                
                                PieChartView(pieOutliersHighFlippedPercentage: $pieOutliersHighFlippedPercentage, pieOutliersLowPercentage: $pieOutliersLowPercentage, pieOutliersHighPercentage: $pieOutliersHighPercentage, compareSessions: $sessionViewModel.strengthIsChecked, pieData: $pieData)
                                    .chartOverlay { chartProxy in
                                        GeometryReader { geometry in
                                            let frame = geometry[chartProxy.plotAreaFrame]
                                            ZStack {
                                                
                                                if(sessionViewModel.averageMeanIsChecked){
                                                    if(isCompareOn){
                                                        Circle()
                                                            .strokeBorder(Color.white, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(prevMeanValBar) / 100.0), height: frame.height * (CGFloat(prevMeanValBar) / 100.0))
                                                    } else {
                                                        Circle()
                                                            .strokeBorder(Color.white, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(meanValBar) / 100.0), height: frame.height * (CGFloat(meanValBar) / 100.0))
                                                    }
                                                    
                                                    
                                                    //                                                    Text("Mean: \(Int(meanValBar))%")
                                                    //                                                        .padding(.bottom, (frame.height * (CGFloat(meanValBar) / 100.0)) + 15)
                                                    //                                                        .font(.body.bold())
                                                    //                                                        .foregroundColor(.cyan)
                                                }
                                                if(sessionViewModel.medianIsChecked){
                                                    if(isCompareOn){
                                                        Circle()
                                                            .strokeBorder(Color.gray, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(prevMedianValBar) / 100.0), height: frame.height * (CGFloat(prevMedianValBar) / 100.0))
                                                    } else {
                                                        Circle()
                                                            .strokeBorder(Color.gray, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(medianValBar) / 100.0), height: frame.height * (CGFloat(medianValBar) / 100.0))
                                                    }
                                                    
                                                    
                                                    //                                                    Text("Median: \(Int(medianValBar))%")
                                                    //                                                        .padding(.bottom, (frame.height * (CGFloat(medianValBar) / 100.0)) + 15)
                                                    //                                                        .font(.body.bold())
                                                    //                                                        .foregroundColor(.black)
                                                }
                                                if(sessionViewModel.stdDeviationIsChecked){
                                                    if(isCompareOn){
                                                        Circle()
                                                            .strokeBorder(Color.black, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(prevDeviationValBar.standardDeviation) / 100.0), height: frame.height * (CGFloat(prevDeviationValBar.standardDeviation) / 100.0))
                                                    } else {
                                                        Circle()
                                                            .strokeBorder(Color.black, lineWidth: 5)
                                                            .frame(width: frame.width * (CGFloat(deviationValBar.standardDeviation) / 100.0), height: frame.height * (CGFloat(deviationValBar.standardDeviation) / 100.0))
                                                    }
                                                    
                                                    
                                                    //                                                    Text("Standard Deviation: \(Int(deviationValBar.standardDeviation))%")
                                                    //                                                        .padding(.bottom, (frame.height * (CGFloat(deviationValBar.standardDeviation) / 100.0)) + 15)
                                                    //                                                        .font(.body.bold())
                                                    //                                                        .foregroundColor(.mint)
                                                    
                                                    //                                                    if(deviationValBar.variance < 50) {
                                                    //                                                        Text("Variance: \(Int(deviationValBar.variance))%")
                                                    //                                                            .font(.title2.bold())
                                                    //                                                            .foregroundColor(.secondary)
                                                    //                                                    } else {
                                                    //                                                        Text("Variance: \(Int(deviationValBar.variance))% (off chart)")
                                                    //                                                            .font(.title2.bold())
                                                    //                                                            .foregroundColor(.secondary)
                                                    //                                                    }
                                                }
                                                //                                            Text("Median: 58%")
                                                //                                                .font(.callout)
                                                //                                                .foregroundStyle(.secondary)
                                                //                                            Text("Mean: 52%")
                                                //                                                .font(.callout)
                                                //                                                .foregroundStyle(.secondary)
                                                //                                            Text("Standard Deviation: 28%")
                                                //                                                .font(.callout)
                                                //                                                .foregroundStyle(.secondary)
                                                if (isCompareOn) {
                                                    
                                                    
                                                    if( isShowingChartPopup) {
                                                        ZStack{
                                                            RoundedRectangle(cornerRadius: 12)
                                                            //.fill(Color.white)
                                                                .foregroundStyle(.white)
                                                                .opacity(1.0)
                                                            
                                                            
                                                            HStack{
                                                                Spacer()
                                                                Rectangle()
                                                                    .frame(width: 35)
                                                                    .foregroundStyle(.clear)
                                                                Text("""
                                                                 The compare toggle anchors the outlier sliders to previous session.
                                                                 It also changes the scores in the legend to the previous session.
                                                                 """
                                                                )
                                                                .font(.custom("InriaSans-Regular",  size: 40))
                                                                Spacer()
                                                                Spacer()
                                                                VStack{
                                                                    Button(action: {
                                                                        isShowingChartPopup = false
                                                                    }, label: {
                                                                        Image(systemName: "xmark.circle.fill")
                                                                            .font(.system(size: 50))
                                                                            .foregroundStyle(.orange)
                                                                            .padding()
                                                                    })
                                                                    Spacer()
                                                                    Spacer()
                                                                }
                                                                
                                                                
                                                            }
                                                            
                                                        }
                                                        .transition(.scale)
                                                        .animation(.easeInOut)
                                                        .frame(width: UIScreen.main.bounds.width - 50 - 160, height:  (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                                                        
                                                        
                                                    }
                                                }
                                            }
                                            .position(x: frame.midX, y: frame.midY)

                                        }
                                    } //
                                //                                Circle()
                                //                                    .frame(width: UIScreen.main.bounds.width - piePadding, height: UIScreen.main.bounds.width - piePadding + 10)
                                //                                    .foregroundStyle(Color(red: 0.9, green: 0.9, blue: 0.9))
                            }
                            Rectangle()
                                .foregroundStyle(.clear)
                                .frame(height: 150)
                            /*
                             Legend
                             */
                            ZStack{
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(Color.clear)
                                    .frame(width: 600, height: 80)
                                
                                VStack{
                                    if(!isCompareOn){
                                        HStack {
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Reflexes \n\n\(getScoresFromJSON()![0])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Stationary \n\n\(getScoresFromJSON()![1])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Locomotion \n\n\(getScoresFromJSON()![2])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Movement \n\n\(getScoresFromJSON()![3])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Graphing \n\n\(getScoresFromJSON()![4])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Visual Motor Integration \n\(getScoresFromJSON()![5])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Object Manipulation \n\n\(getScoresFromJSON()![6])").font(.system(size: 15))
                                            }
                                            Spacer()
                                        }.padding(.leading, /*@START_MENU_TOKEN@*/10/*@END_MENU_TOKEN@*/)
                                    } else {
                                        HStack {
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Reflexes \n\n\(getPreviousScoresFromJSON()![0])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Stationary \n\n\(getPreviousScoresFromJSON()![1])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Locomotion \n\n\(getPreviousScoresFromJSON()![2])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Movement \n\n\(getPreviousScoresFromJSON()![3])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Graphing \n\n\(getPreviousScoresFromJSON()![4])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Visual Motor Integration \n\(getPreviousScoresFromJSON()![5])").font(.system(size: 15))
                                            }
                                            VStack {
                                                Circle()
                                                    .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                                                    .frame(width: 20, height: 20)
                                                Text("Object Manipulation \n\n\(getPreviousScoresFromJSON()![6])").font(.system(size: 15))
                                            }
                                            Spacer()
                                        }.padding(.leading, /*@START_MENU_TOKEN@*/10/*@END_MENU_TOKEN@*/)
                                    }
                                }
                            }
                            .frame(width: UIScreen.main.bounds.width - piePadding, height: 100) //legend
                            .position(x: (UIScreen.main.bounds.width / 2))
                            
                            HStack {
                                RangeSliderPercentage(lowerOutliers: $pieOutliersLowPercentage, upperOutliers: $pieOutliersHighPercentage, flippedUpperOutliers: $pieOutliersHighFlippedPercentage, range: 0.0...outlierMaxPercentage)
                                    .frame(maxWidth: .infinity)
                                
                                
                                Toggle(isOn: $isCompareOn) {
                                    Text("Compare \nPrev")
                                        
                                    
                                }
                                .frame(width: 130)
                                .toggleStyle(.switch)
                                .onChange(of: isCompareOn) { oldValue, newValue in
                                    isShowingChartPopup = true
                                }
                                    
                            }
                            .frame(width: UIScreen.main.bounds.width - piePadding)
                            .position(x: (UIScreen.main.bounds.width / 2))
                            
                        }
                        
                        
                    }
                    
                    
                }
                .onChange(of: [pieOutliersLowPercentage, pieOutliersHighPercentage]){ newval in
                    updateCharts()
                }
                
            }
            
            
            
            /*
             Scatter Chart
             
             supports:
             Compare
             outlier selection
             
             */
            
            if sessionViewModel.radarChartIsChecked{
                VStack{
                    RadarChartView(radarOutliersHighFlippedPercentage: $radarOutliersHighFlippedPercentage, radarOutliersLowPercentage: $radarOutliersLowPercentage, radarOutliersHighPercentage: $radarOutliersHighPercentage, compareSessions: $sessionViewModel.strengthIsChecked, radarData: $radarData, chartDataCompare: $radarDataCompare)
                        .frame(width: UIScreen.main.bounds.width * ( 3 / 3) )
                    HStack {
                        Circle()
                            .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                            .frame(width: 20, height: 20)
                        Text("Reflexes")
                        Circle()
                            .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                            .frame(width: 20, height: 20)
                        Text("Stationary")
                        Circle()
                            .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                            .frame(width: 20, height: 20)
                        Text("Locomotion")
                        Circle()
                            .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                            .frame(width: 20, height: 20)
                        Text("Movement")
                        Circle()
                            .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                            .frame(width: 20, height: 20)
                        Text("Grasping")
                        Circle()
                            .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                            .frame(width: 20, height: 20)
                        Text("Visual Motor Integration")
                        Circle()
                            .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                            .frame(width: 20, height: 20)
                        Text("Object Manipulation")
                        Spacer()
                    }
                    .frame(width: UIScreen.main.bounds.width * ( 3 / 3) - radarPadding)
                    
                    RangeSliderPercentage(lowerOutliers: $radarOutliersLowPercentage, upperOutliers: $radarOutliersHighPercentage, flippedUpperOutliers: $radarOutliersHighFlippedPercentage, range: 0.0...outlierMaxPercentage)
                        .frame(width: UIScreen.main.bounds.width * ( 3 / 3) - radarPadding)
                }
                .onChange(of: [radarOutliersLowPercentage, radarOutliersHighPercentage]){ newval in
                    updateCharts()
                }
                
                
            }
            
            
            Rectangle()
                .foregroundStyle(.clear)
                .frame(height: 100)
            
            
            
            
        }
        
    }
}

/* Diagrams
 This view enables the core functionality of the parent view
 several checkboxes indicate the part of report that the client wants to configure i.e.
 it "configures the report"
 
 This implementation plugs right in to the sessionViewModel, which is saving/loading, fetching, & passing through the heirarchy.
 */


extension ConfigureReportView {
    var diagrams: some View {
        HStack {
            
            //Column 1
            VStack {
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.averageMeanIsChecked)
                    Text("Average/Mean")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.averageMeanIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                    
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.medianIsChecked)
                    Text("Median")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.medianIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                    
                    
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.stdDeviationIsChecked)
                    Text("Standard Deviation & Variance")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.stdDeviationIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                    
                    
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                Spacer()
            }
            .padding()
            Spacer()
            
            //Column 2
            VStack{
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.barChartIsChecked)
                    
                    Text("Bar Chart")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.barChartIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.scatterChartIsChecked)
                    Text("Scatter Plot")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.scatterChartIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.pieChartIsChecked)
                    Text("Pie Chart")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.pieChartIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.radarChartIsChecked)
                    Text("Radar Chart")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onTapGesture {
                            $sessionViewModel.radarChartIsChecked.wrappedValue.toggle()
                        }
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                
                Spacer()
                
            }
            .padding()
            
            Spacer()
            
            //Column 3
            VStack {
                HStack{
                    CheckBoxViewModel(isChecked: $sessionViewModel.strengthIsChecked)
                    Text("Compare Sessions")
                        .font(.custom("InriaSans-Regular", size: 22))
                        .onChange(of: sessionViewModel.strengthIsChecked){ newVal in
                            
                            
                            if(sessionViewModel.strengthIsChecked == true){
                                if(toggleSession == 1){
                                    //allow the toggle
                                } else {
                                    //$sessionViewMaodel.strengthIsChecked.wrappedValue = false
                                    toggleSession = 1
                                }
                                updateCharts()
                                
                            }
                            
                        }
                    Spacer()
                    
                    
                }
                .frame(width: UIScreen.main.bounds.width / 4)
                .padding()
                
                Spacer()
                
            }
            
            
            
        }
        .frame(width: UIScreen.main.bounds.width - 40)
        .background(Color.black.opacity(0.1))
        .cornerRadius(30)
        .padding()
    }
}

/*
 Checkbox views for average, median, & std deviation & variance
 */

extension ConfigureReportView{
    var average: some View {
        VStack {
            Text("Average/Mean")
                .font(.custom("InriaSans-Regular", size: 20))
                .bold()
                .foregroundColor(.white)
                .padding()
            Text(meanString)
                .font(.custom("InriaSans-Regular", size: 24))
                .foregroundColor(.white)
                .bold()
                .padding(25)
                .padding(.horizontal, 25)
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
                .font(.custom("InriaSans-Regular", size: 20))
                .bold()
                .foregroundColor(.white)
                .padding()
            Text(medianString)
                .font(.custom("InriaSans-Regular", size: 24))
                .foregroundColor(.white)
                .bold()
                .padding(25)
                .padding(.horizontal, 25)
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
            
            
            Text("Standard Deviation & Variance")
                .font(.custom("InriaSans-Regular", size: 20))
                .bold()
                .foregroundColor(.white)
                .padding()
            HStack{
                Text(deviationString)
                    .font(.custom("InriaSans-Regular", size: 24))
                    .foregroundColor(.white)
                    .bold()
                    .padding(25)
                    .padding(.horizontal, 25)
                    .background(Color.accentColor)
                    .cornerRadius(30)
                Text(varianceString)
                    .font(.custom("InriaSans-Regular", size: 24))
                    .foregroundColor(.white)
                    .bold()
                    .padding(25)
                    .padding(.horizontal, 25)
                    .background(Color.accentColor)
                    .cornerRadius(30)
            }
        }
        .frame(width: UIScreen.main.bounds.width / 3)
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
    }
    
    
}


/* Bar Chart
 This is the implementation of the bar chart for ConfigureReportView
 It is a modified version of the stock SwiftUI bar chart
 
 It combines Swift's declarative style & bindings with an update fn, which allows for both live updates to happen automatically & segmented configuration of the view to happen on update.
 */

extension ConfigureReportView{
    
    var barChart: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.9, green: 0.9, blue: 0.9))
                    .frame(width: UIScreen.main.bounds.width - 50, height: (UIScreen.main.bounds.width - 50 - 160) / 2 + 285 + 175)
                
                VStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.clear)
                        .frame(height: 50)
                    
                    //As an alternative, this implementation uses SwiftUI instead of metal
                    //                    Chart {
                    //                        ForEach(barData) { data in
                    //
                    //                            let compareBar = barDataCompare.first(where: {$0.category == data.category})
                    //
                    //                            if(sessionViewModel.strengthIsChecked) {
                    //                                BarMark(
                    //                                    x: .value("Category", "\(compareBar!.category) - Compare"),
                    //                                    y: .value("Score", compareBar!.categoryPercentage)
                    //                                )
                    //                                .foregroundStyle(by: .value("Color", data.category))
                    //
                    //                            }
                    //
                    //                            BarMark(
                    //                                x: .value("Category", data.category),
                    //                                y: .value("Score", data.categoryPercentage)
                    //                            )
                    //                            .foregroundStyle(by: .value("Color", data.category))
                    //
                    //
                    //                            if(sessionViewModel.averageMeanIsChecked){
                    //                                if(sessionViewModel.medianIsChecked) {
                    //                                    //Only show mean if not overlapping median, otherwise show both in mean line
                    //                                    if (medianValBar - meanValBar > 2 || meanValBar - medianValBar > 2) {
                    //
                    //                                        RuleMark(y: .value("Mean", meanValBar))
                    //                                            .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                    //                                            .annotation(position: .leading, alignment: .trailing){
                    //                                                Text("Mean")
                    //                                                    .font(.custom("InriaSans-Regular", size: 10))
                    //                                            }
                    //                                    } else {
                    //                                        RuleMark(y: .value("Mean", meanValBar))
                    //                                            .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                    //                                            .annotation(position: .leading, alignment: .trailing){
                    //                                                Text("Mean & Median")
                    //                                                    .font(.custom("InriaSans-Regular", size: 10))
                    //
                    //                                            }
                    //                                    }
                    //
                    //                                } else {
                    //                                    RuleMark(y: .value("Mean", meanValBar))
                    //                                        .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                    //                                        .annotation(position: .leading, alignment: .trailing){
                    //                                            Text("Mean")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //                                }
                    //                            }
                    //
                    //                            if(sessionViewModel.medianIsChecked){
                    //                                if(sessionViewModel.averageMeanIsChecked) { //Only show median if not overlapping mean
                    //                                    if (medianValBar - meanValBar > 2 || meanValBar - medianValBar > 2) {
                    //                                        RuleMark(y: .value("Median", medianValBar))
                    //                                            .foregroundStyle(Color(red: 0.65, green: 0.65, blue: 0.65))
                    //                                            .annotation(position: .leading, alignment: .trailing){
                    //                                                Text("Median")
                    //                                                    .font(.custom("InriaSans-Regular", size: 10))
                    //
                    //                                            }
                    //                                    }
                    //                                } else { //Mean isn't checked, always show median
                    //                                    RuleMark(y: .value("Median", medianValBar))
                    //                                        .foregroundStyle(Color(red: 0.65, green: 0.65, blue: 0.65))
                    //                                        .annotation(position: .leading, alignment: .trailing){
                    //                                            Text("Median")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //
                    //                                        }
                    //                                }
                    //
                    //                            }
                    //                            if(sessionViewModel.stdDeviationIsChecked){
                    //                                RuleMark(y: .value("StdDev", meanValBar + Int(deviationValBar.standardDeviation)))
                    //                                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                    .foregroundStyle(.gray)
                    //                                    .annotation(position: .leading, alignment: .trailing){
                    //                                        if(deviationValBar.standardDeviation > 5) {
                    //                                            Text("Std Dev")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //
                    //                                    }
                    //
                    //                                RuleMark(y: .value("StdDev", meanValBar - Int(deviationValBar.standardDeviation)))
                    //                                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                    .foregroundStyle(.gray)
                    //                                    .annotation(position: .leading, alignment: .trailing){
                    //                                        if(deviationValBar.standardDeviation > 5) {
                    //                                            Text("Std Dev")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //
                    //                                    }
                    //
                    //
                    //                                if(deviationValBar.variance < 50 && deviationValBar.variance > 10){
                    //                                    RuleMark(y: .value("Var", meanValBar + Int(deviationValBar.variance)))
                    //                                        .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                        .foregroundStyle(.gray)
                    //                                        .annotation(position: .leading, alignment: .trailing){
                    //                                            Text("Variance")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //
                    //                                    RuleMark(y: .value("Var", meanValBar - Int(deviationValBar.variance)))
                    //                                        .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                        .foregroundStyle(.gray)
                    //                                        .annotation(position: .leading, alignment: .trailing){
                    //                                            Text("Variance")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //                                }
                    //
                    //                                if(showOutlierHighBar == true){
                    //                                    RuleMark(y: .value("Outlier High", Int(100 - barOutliersHighPercentage)))
                    //                                        //.lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                        .foregroundStyle(.red)
                    //                                        .annotation(position: .trailing, alignment: .trailing){
                    //                                            Text("Outlier")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //                                }
                    //                                if(showOutlierLowBar == true){
                    //                                    RuleMark(y: .value("Outlier Low", Int(barOutliersLowPercentage)))
                    //                                        //.lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                    //                                        .foregroundStyle(.red)
                    //                                        .annotation(position: .trailing, alignment: .trailing){
                    //                                            Text("Outlier")
                    //                                                .font(.custom("InriaSans-Regular", size: 10))
                    //                                        }
                    //                                }
                    //
                    //                            }
                    //                        }
                    //                    }
                    //                    //160 px extra space for Rule Mark labels (eg mean, median, std dev)
                    ZStack{
                        
                        controller(compare: compare, POLin: POLin, POLcomp: POLComp, POLin1: POLin1, median: medianValBar, mean: meanValBar, std: Int(deviationValBar.standardDeviation), vari: Int(deviationValBar.variance), magnify: isMagnified)

                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                        
                        
                        HStack{
                            //Right Margin
                            Rectangle()
                                .fill(.clear)
                                .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                            
                            VStack{
                                
                                ZStack{
                                    
                                    Rectangle()
                                        .fill(Color.clear)
                                        .frame(width: 50, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                                    VStack(spacing: 0){
                                        
                                        ZStack{
                                            VStack(spacing: 0){
                                                ZStack{
                                                    Rectangle()
                                                        .fill(Color.clear)
                                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                    VStack{
                                                        if(isMagnified){
                                                            Text("\(highestScore)")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        else {
                                                            Text("100")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        
                                                        Spacer()
                                                        Spacer()
                                                    }
                                                }
                                            }
                                            .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                        }
                                        ZStack{
                                            VStack(spacing: 0){
                                                ZStack{
                                                    Rectangle()
                                                        .fill(Color.clear)
                                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                    VStack{
                                                        if(isMagnified){
                                                            Text("\(Int(Float(highestScore - lowestScore) * 0.75) + lowestScore)")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        else {
                                                            Text("75")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        
                                                        Spacer()
                                                        Spacer()
                                                    }
                                                }
                                            }
                                            .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                        }
                                        ZStack{
                                            VStack(spacing: 0){
                                                ZStack{
                                                    Rectangle()
                                                        .fill(Color.clear)
                                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                    VStack{
                                                        if(isMagnified){
                                                            Text("\(Int(Float(highestScore - lowestScore) * 0.50) + lowestScore)")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        else {
                                                            Text("50")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        
                                                        Spacer()
                                                        Spacer()
                                                    }
                                                }
                                            }
                                            .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                        }
                                        
                                        ZStack{
                                            VStack(spacing: 0){
                                                ZStack{
                                                    Rectangle()
                                                        .fill(Color.clear)
                                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                    VStack{
                                                        if(isMagnified){
                                                            Text("\(Int(Float(highestScore - lowestScore) * 0.25) + lowestScore)")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        else {
                                                            Text("25")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        
                                                        Spacer()
                                                        Spacer()
                                                        if(isMagnified){
                                                            Text("\(lowestScore)")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        else {
                                                            Text("0")
                                                                .font(.custom("InriaSans-Regular", size: 24))
                                                                .frame(height:15)
                                                        }
                                                        
                                                    }
                                                    
                                                }
                                            }
                                            .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                        }
                                    }
                                    .frame(width: 50, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                                    
                                    
                                }
                                
                            }
                            Spacer()
                                .frame(width: 50)
                            
                            
                        }
                    }
                    
                    
                    /*
                     Legend
                     */
                    ZStack{
                        
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.clear)
                            .frame(width: 600, height: 100)
                        
                        
                        
                        VStack{
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.clear)
                                .frame(width: 10, height: 35)
                            HStack {
                                if (POLComp == false) {
                                    Circle()
                                        .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Reflexes \(getScoresFromJSON()![0])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    Circle()
                                        .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Stationary \(getScoresFromJSON()![1])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Locomotion \(getScoresFromJSON()![2])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Movement \(getScoresFromJSON()![3])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    Circle()
                                        .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Grasping \(getScoresFromJSON()![4])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Visual Motor Integration \(getScoresFromJSON()![5])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    Circle()
                                        .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Object Manipulation \(getScoresFromJSON()![6])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Spacer()
                                    
                                } else {
                                    Circle()
                                        .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Reflexes \(getPreviousScoresFromJSON()![0])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Stationary \(getPreviousScoresFromJSON()![1])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Locomotion \(getPreviousScoresFromJSON()![2])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Movement \(getPreviousScoresFromJSON()![3])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Grasping \(getPreviousScoresFromJSON()![4])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Visual Motor Integration \(getPreviousScoresFromJSON()![5])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Circle()
                                        .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                                        .frame(width: 20, height: 20)
                                    Text("Object Manipulation \(getPreviousScoresFromJSON()![6])")
                                        .frame(width: 80, height: 80)
                                        .font(.custom("InriaSans-Regular", size: 12))
                                    
                                    
                                    Spacer()
                                }
                                
                            }
                            
                            if(sessionViewModel.medianIsChecked){
                                HStack{
                                    Text("Median: \(Int(medianValBar))%")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    Rectangle()
                                        .frame(width: 100, height: 2)
                                        .foregroundStyle(Color(red: 253 / 255, green: 149 / 255, blue: 38 / 255))
                                    Spacer()
                                }
                            }
                            
                            if(sessionViewModel.averageMeanIsChecked){
                                HStack{
                                    Text("Mean: \(Int(meanValBar))%")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    Rectangle()
                                        .frame(width: 100, height: 2)
                                        .foregroundStyle(Color(red: 56 / 255, green: 175 / 255, blue: 197 / 255))
                                    Spacer()
                                }
                            }
                            
                            if(sessionViewModel.stdDeviationIsChecked){
                                HStack {
                                    Text("Standard Deviation: \(Int(deviationValBar.standardDeviation))% LHS")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    Rectangle()
                                        .frame(width: 5, height: 40)
                                        .foregroundStyle(Color(red: 100 / 255, green: 100 / 255, blue: 100 / 255))
                                    
                                    Spacer()
                                }
                                HStack{
                                    if(deviationValBar.variance < 50) {
                                        Text("Variance: \(Int(deviationValBar.variance))% RHS")
                                            .font(.custom("InriaSans-Regular", size: 10))
                                        Rectangle()
                                            .frame(width: 5, height: 40)
                                            .foregroundStyle(Color(red: 200 / 255, green: 200 / 255, blue: 200 / 255))


                                        
                                        Spacer()
                                    } else {
                                        Text("Variance: \(Int(deviationValBar.variance))% (off chart) RHS")
                                            .font(.custom("InriaSans-Regular", size: 10))
                                        Rectangle()
                                            .frame(width: 5, height: 40)
                                            .foregroundStyle(Color(red: 200 / 255, green: 200 / 255, blue: 200 / 255))
                                        
                                        
                                        Spacer()
                                    }
                                }
                            }
                            
                            HStack{
                                Text("Current Session: ")
                                    .font(.custom("InriaSans-Regular", size: 10))
                                Rectangle()
                                    .fill(Color(red: 254 / 255, green: 203 / 255, blue: 47 / 255))
                                    .frame(width: 25, height: 25)
                                
                                Spacer()
                            }
                            //.frame(width: chartWidthMinusMargin)
                            if($sessionViewModel.strengthIsChecked.wrappedValue == true){
                                HStack{
                                    Text("Previous Session: ")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    VStack{
                                        Rectangle()
                                            .fill(.clear)
                                            .frame(width: 10, height: 10)
                                        iconControllerRepresentable()
                                            .frame(width: 50, height: 50)
                                    }
                                    
                                    
                                    Spacer()
                                }
                            } else {
                                //Only show the icon for previous session if the compare session toggle is checked.
                            }
                            
                            //.frame(width: chartWidthMinusMargin)vc
                            Rectangle()
                                .fill(.clear)
                                .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75, height: 10)
                            Spacer()
                        }
                        
                        
                    }
                    //legend
                    .frame(width: UIScreen.main.bounds.width - 50 - 160, height: 250) //legend
                    
                    /*
                     Sliders
                     */
                    ZStack {
                        
                        Rectangle()
                            .fill(Color.clear)
                        VStack{
                            //                            Rectangle()
                            //                                .fill(Color.clear)
                            //                                .frame(height: 75)
                            
                            HStack{
                                Text("Remove outliers: ")
                                    .frame(width: 100)
                                    .padding()
                                
                                RangeSliderPercentage(lowerOutliers: $barOutliersLowPercentage, upperOutliers: $barOutliersHighPercentage, flippedUpperOutliers: $barOutliersHighFlippedPercentage, range: 0.0...outlierMaxPercentage)
                                if(sessionViewModel.strengthIsChecked){
                                    HStack{
                                        Text("Compare")
                                            .frame(width: 100)
                                        Toggle("", isOn: $POLComp)
                                            .frame(width: 50)
                                    }
                                    
                                }
                                ZStack{
                                    RoundedRectangle(cornerSize: CGSize(width: 15, height: 15))
                                        .foregroundStyle(.white)
                                        .frame(width: 50, height: 50)
                                    
                                    Button(action: {
                                        if(isMagnified == true){
                                            isMagnifiedPopup = true
                                        }else {
                                            isMagnifiedPopup = false
                                            
                                        }
                                        magnifiedPopupCount = magnifiedPopupCount + 1
                                        
                                        isMagnified.toggle()
                                        
                                    }, label: {
                                        Image(systemName: "magnifyingglass")
                                            .font(.system(size: 35))
                                            .foregroundStyle(.orange)
                                            .padding()
                                    })
                                }
                                
                                
                            }
                        }
                    }
                    .onChange(of: sessionViewModel.strengthIsChecked){ newVal in
                        //metalController.mViewController.setCompare(compare: newVal)
                        //metalController.compare = newVal
                        compare = newVal
                        if(newVal == false){
                            POLComp = false
                            POLCompScat = false
                            
                        }
                    }
                    .onChange(of: isMagnified){ newVal in
                        updateCharts()
                    }
                    .onChange(of: barOutliersHighPercentage){
                        
                        //metalController.mViewController.updatePOLin(POLin: 100 - Int(barOutliersHighPercentage), POLComp: POLComp)
                        POLin = 100 - Int(barOutliersHighPercentage)
                        
                        
                    }
                    .onChange(of: barOutliersLowPercentage){
                        
                        //metalController.mViewController.updatePOLin(POLin: 100 - Int(barOutliersHighPercentage), POLComp: POLComp)
                        POLin1 = Int(barOutliersLowPercentage)
                        
                        
                    }
                    .onChange(of: POLComp)
                    {
                        self.isShowingPopup = POLComp
                    }
                    .frame(width: chartWidth, height: 100)  //sliders
                    
                    
                }
                
                
                if( isShowingPopup) {
                    ZStack{
                        RoundedRectangle(cornerRadius: 12)
                        //.fill(Color.white)
                            .foregroundStyle(.white)
                            .opacity(1.0)
                        
                        
                        HStack{
                            Spacer()
                            Rectangle()
                                .frame(width: 35)
                                .foregroundStyle(.clear)
                            Text("""
                                 The compare toggle anchors the outlier sliders to previous session.
                                 It also changes the scores in the legend to the previous session.
                                 """
                            )
                            .font(.custom("InriaSans-Regular",  size: 40))
                            Spacer()
                            Spacer()
                            VStack{
                                Button(action: {
                                    isShowingPopup = false
                                }, label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 50))
                                        .foregroundStyle(.orange)
                                        .padding()
                                })
                                Spacer()
                                Spacer()
                            }
                            
                            
                        }
                        
                    }
                    .transition(.scale)
                    .animation(.easeInOut)
                    .frame(width: UIScreen.main.bounds.width - 50 - 160, height:  (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                    
                    
                }
                if( isMagnifiedPopup && magnifiedPopupCount < 2) {
                    ZStack{
                        RoundedRectangle(cornerRadius: 12)
                        //.fill(Color.white)
                            .foregroundStyle(.white)
                            .opacity(1.0)
                        
                        
                        HStack{
                            Spacer()
                            Rectangle()
                                .frame(width: 35)
                                .foregroundStyle(.clear)
                            Text("""
                                 The magnify button adjusts the scale of the graph to the lowest score (\(lowestScoreExact)) & highest score (\(highestScoreExact)).
                                 
                                 
                                 """
                            )
                            .font(.custom("InriaSans-Regular",  size: 40))
                            Spacer()
                            Spacer()
                            VStack{
                                Button(action: {
                                    isMagnifiedPopup = false
                                }, label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 50))
                                        .foregroundStyle(.orange)
                                        .padding()
                                })
                                Spacer()
                                Spacer()
                            }
                            
                            
                        }
                        
                    }
                    .transition(.scale)
                    .animation(.easeInOut)
                    .frame(width: UIScreen.main.bounds.width - 50 - 160, height:  (UIScreen.main.bounds.width - 50 - 160 + 75) / 2.0)
                }
                
                
            }.padding(.horizontal, 25)
            
            
        }
        
    }
}
/* DottedLine
 
 This line is intended to directly match the stock Apple dotted line used in the chart
 
 */

struct DottedLine: Shape {
    var lineLength: CGFloat
    var lineSpacing: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let totalDistance = lineLength + lineSpacing
        let numberOfLines = Int(rect.width / totalDistance)
        
        for index in 0..<numberOfLines {
            let startX = CGFloat(index) * totalDistance
            
            let line = CGRect(x: startX, y: 0, width: lineLength, height: rect.height)
            path.addRect(line)
        }
        
        return path
    }
}

/* Scatter Chart
 Here is the implementation for Scatter Chart.
 Much like the Bar Chart, it is SwiftUI Chart with modifications for extra functionality.
 */

extension ConfigureReportView{
    var chartWidth:CGFloat{ UIScreen.main.bounds.width - 50 } //Adjusts the size of the chart
    var chartWidthMinusMargin: CGFloat { chartWidth - 160 }
    var chartHeight: CGFloat { 300 }
    
    var scatterChart: some View {
        ZStack {
            
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.clear)
                .frame(width: chartWidth)
            
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.black.opacity(0.08))
                .frame(width: chartWidth)
            
            
            VStack {
                Rectangle()
                    .fill(Color.clear)
                    .frame(height: 20)
                //                Chart {
                //                    ForEach(scatterData) { data in
                //
                //                        let compareScatter = scatterDataCompare.first(where: {$0.category == data.category})
                //
                //                        PointMark(
                //                            x: .value("Score", data.category),
                //                            y: .value("Category", data.categoryPercentage)
                //                        ).foregroundStyle(by: .value("Category", data.category))
                //
                //                        if(sessionViewModel.strengthIsChecked){
                //                            PointMark(
                //                                x: .value("Score", "\(compareScatter!.category) - Compare"),
                //                                y: .value("Category", compareScatter!.categoryPercentage)
                //                            ).foregroundStyle(Color.black)
                //                        }
                //
                //                        if(sessionViewModel.averageMeanIsChecked){
                //                            if(sessionViewModel.medianIsChecked) {
                //                                //Only show mean if not overlapping median, otherwise show both in mean line
                //                                if (medianValScat - meanValScat > 2 || meanValScat - medianValScat > 2) {
                //
                //                                    RuleMark(y: .value("Mean", meanValScat))
                //                                        .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                //                                        .annotation(position: .leading, alignment: .trailing){
                //                                            Text("Mean")
                //                                                .font(.custom("InriaSans-Regular", size: 10))
                //                                        }
                //                                } else {
                //                                    RuleMark(y: .value("Mean", meanValScat))
                //                                        .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                //                                        .annotation(position: .leading, alignment: .trailing){
                //                                            Text("Mean & Median")
                //                                                .font(.custom("InriaSans-Regular", size: 10))
                //
                //                                        }
                //                                }
                //
                //                            } else {
                //                                RuleMark(y: .value("Mean", meanValScat))
                //                                    .foregroundStyle(Color(red: 0.5, green: 0.5, blue: 0.5))
                //                                    .annotation(position: .leading, alignment: .trailing){
                //                                        Text("Mean")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //                                    }
                //                            }
                //                        }
                //
                //                        if(sessionViewModel.medianIsChecked){
                //                            if(sessionViewModel.averageMeanIsChecked) { //Only show median if not overlapping mean
                //                                if (medianValScat - meanValScat > 2 || meanValScat - medianValScat > 2) {
                //                                    RuleMark(y: .value("Median", medianValScat))
                //                                        .foregroundStyle(Color(red: 0.65, green: 0.65, blue: 0.65))
                //                                        .annotation(position: .leading, alignment: .trailing){
                //                                            Text("Median")
                //                                                .font(.custom("InriaSans-Regular", size: 10))
                //
                //                                        }
                //                                }
                //                            } else { //Mean isn't checked, always show median
                //                                RuleMark(y: .value("Median", medianValScat))
                //                                    .foregroundStyle(Color(red: 0.65, green: 0.65, blue: 0.65))
                //                                    .annotation(position: .leading, alignment: .trailing){
                //                                        Text("Median")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //
                //                                    }
                //                            }
                //
                //                        }
                //                        if(sessionViewModel.stdDeviationIsChecked){
                //                            RuleMark(y: .value("StdDev", meanValScat + Int(deviationValScat.standardDeviation)))
                //                                .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                //                                .foregroundStyle(.gray)
                //                                .annotation(position: .leading, alignment: .trailing){
                //                                    if(deviationValScat.standardDeviation > 5) {
                //                                        Text("Std Dev")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //                                    }
                //
                //                                }
                //
                //                            RuleMark(y: .value("StdDev", meanValScat - Int(deviationValScat.standardDeviation)))
                //                                .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                //                                .foregroundStyle(.gray)
                //                                .annotation(position: .leading, alignment: .trailing){
                //                                    if(deviationValScat.standardDeviation > 5) {
                //                                        Text("Std Dev")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //                                    }
                //
                //                                }
                //
                //
                //                            if(deviationValScat.variance < 50 && deviationValScat.variance > 10){
                //                                RuleMark(y: .value("Var", meanValScat + Int(deviationValScat.variance)))
                //                                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                //                                    .foregroundStyle(.gray)
                //                                    .annotation(position: .leading, alignment: .trailing){
                //                                        Text("Variance")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //                                    }
                //
                //                                RuleMark(y: .value("Var", meanValScat - Int(deviationValScat.variance)))
                //                                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [10]))
                //                                    .foregroundStyle(.gray)
                //                                    .annotation(position: .leading, alignment: .trailing){
                //                                        Text("Variance")
                //                                            .font(.custom("InriaSans-Regular", size: 10))
                //                                    }
                //                            }
                //                        }
                //
                //                        if(showOutlierHighScat == true){
                //                            RuleMark(y: .value("Outlier High", Int(100 - scatterOutliersHighPercentage)))
                //                                .foregroundStyle(.red)
                //                                .annotation(position: .trailing, alignment: .trailing){
                //                                    Text("Outlier")
                //                                        .font(.custom("InriaSans-Regular", size: 10))
                //                                }
                //                        }
                //                        if(showOutlierLowScat == true){
                //                            RuleMark(y: .value("Outlier Low", Int(scatterOutliersLowPercentage)))
                //                                .foregroundStyle(.red)
                //                                .annotation(position: .trailing, alignment: .trailing){
                //                                    Text("Outlier")
                //                                        .font(.custom("InriaSans-Regular", size: 10))
                //                                }
                //                        }
                //
                //                    }
                //                }
                //                .frame(width: chartWidthMinusMargin, height: chartHeight)
                //                .chartYScale(domain: [0,100])
                //                .chartYAxis {
                //                    AxisMarks(position: .trailing)
                //                }
                //                .chartXAxis{}
                //
                //                /*
                //                 Legend
                //                 */
                //
                //                ZStack {
                //                    RoundedRectangle(cornerRadius: 24)
                //                        .fill(Color.clear)
                //                        .frame(height: 100)
                //                    VStack{
                //
                //                        if(sessionViewModel.medianIsChecked){
                //                            HStack{
                //                                Text("Median: \(Int(medianValScat))%")
                //                                    .font(.custom("InriaSans-Regular", size: 10))
                //                                Rectangle()
                //                                    .frame(width: 100, height: 2)
                //                                    .foregroundStyle(.gray)
                //                                Spacer()
                //                            }
                //                        }
                //
                //                        if(sessionViewModel.averageMeanIsChecked){
                //                            HStack{
                //                                Text("Mean: \(Int(meanValScat))%")
                //                                    .font(.custom("InriaSans-Regular", size: 10))
                //                                Rectangle()
                //                                    .frame(width: 100, height: 2)
                //                                    .foregroundStyle(.gray)
                //                                Spacer()
                //                            }
                //                        }
                //
                //                        if(sessionViewModel.stdDeviationIsChecked){
                //                            HStack {
                //                                Text("Standard Deviation: \(Int(deviationValScat.standardDeviation))%")
                //                                    .font(.custom("InriaSans-Regular", size: 10))
                //                                DottedLine(lineLength: 8, lineSpacing: 7)
                //                                    .frame(width: 100, height: 1)
                //                                    .foregroundStyle(.gray)
                //
                //                                Spacer()
                //                            }
                //
                //                            HStack{
                //                                if(deviationValScat.variance < 50) {
                //                                    Text("Variance: \(Int(deviationValScat.variance))%")
                //                                        .font(.custom("InriaSans-Regular", size: 10))
                //                                    DottedLine(lineLength: 8, lineSpacing: 7)
                //                                        .frame(width: 100, height: 1)
                //                                        .foregroundStyle(.gray)
                //                                    Spacer()
                //                                } else {
                //                                    Text("Variance: \(Int(deviationValScat.variance))% (off chart)")
                //                                        .font(.custom("InriaSans-Regular", size: 10))
                //                                    DottedLine(lineLength: 8, lineSpacing: 7)
                //                                        .frame(width: 100, height: 1)
                //                                        .foregroundStyle(.gray)
                //
                //                                    Spacer()
                //                                }
                //                            }
                //
                //
                //
                //                        }
                //                    }
                //                }
                //                .frame(width: chartWidthMinusMargin)
                
                ZStack{
                    scatController(compare: compare, POLin: POLinScat, POLcomp: POLCompScat, POLin1: POLin1Scat, median: medianValBar, mean: meanValBar, std: Int(deviationValScat.standardDeviation), vari: Int(deviationValScat.variance), magnify: isMagnified)
                        .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                    HStack{
                        Rectangle()
                            .fill(.clear)
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                        
                        VStack{
                            
                            ZStack{
                                Rectangle()
                                    .fill(Color.clear)
                                    .frame(width: 50, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                                
                                VStack(spacing: 0){
                                    ZStack{
                                        VStack(spacing: 0){
                                            ZStack{
                                                Rectangle()
                                                    .fill(Color.clear)
                                                    .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                VStack{
                                                    if(isMagnified){
                                                        Text("\(highestScore)")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    else {
                                                        Text("100")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    
                                                    Spacer()
                                                    Spacer()
                                                }
                                            }
                                        }
                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                    }
                                    ZStack{
                                        VStack(spacing: 0){
                                            ZStack{
                                                Rectangle()
                                                    .fill(Color.clear)
                                                    .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                VStack{
                                                    if(isMagnified){
                                                        Text("\(Int(Float(highestScore - lowestScore) * 0.75) + lowestScore)")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    else {
                                                        Text("75")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    
                                                    Spacer()
                                                    Spacer()
                                                }
                                            }
                                        }
                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                    }
                                    ZStack{
                                        VStack(spacing: 0){
                                            ZStack{
                                                Rectangle()
                                                    .fill(Color.clear)
                                                    .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                VStack{
                                                    if(isMagnified){
                                                        Text("\(Int(Float(highestScore - lowestScore) * 0.50) + lowestScore)")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    else {
                                                        Text("50")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    
                                                    Spacer()
                                                    Spacer()
                                                }
                                            }
                                        }
                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                    }
                                    
                                    ZStack{
                                        VStack(spacing: 0){
                                            ZStack{
                                                Rectangle()
                                                    .fill(Color.clear)
                                                    .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                                VStack{
                                                    if(isMagnified){
                                                        Text("\(Int(Float(highestScore - lowestScore) * 0.25) + lowestScore)")
                                                        
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    else {
                                                        Text("25")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    
                                                    Spacer()
                                                    Spacer()
                                                    if(isMagnified){
                                                        Text("\(lowestScore)")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    else {
                                                        Text("0")
                                                            .font(.custom("InriaSans-Regular", size: 24))
                                                            .frame(height:15)
                                                    }
                                                    
                                                }
                                                
                                            }
                                        }
                                        .frame(width: 50, height: ((UIScreen.main.bounds.width - 50 - 160) / 2.0) / 4.0)
                                    }
                                }
                                .frame(width: 50, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                                
                                
                            }
                            
                        }
                        Spacer()
                            .frame(width: 50)
                        
                        
                    }
                }
                
                
                /*
                 Legend
                 */
                ZStack{
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.clear)
                        .frame(width: 600, height: 100)
                    
                    VStack{
                        
                        HStack {
                            
                            if (POLCompScat == false) {
                                Circle()
                                    .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Reflexes \(getScoresFromJSON()![0])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Stationary \(getScoresFromJSON()![1])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Locomotion \(getScoresFromJSON()![2])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                
                                Circle()
                                    .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Movement \(getScoresFromJSON()![3])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Grasping \(getScoresFromJSON()![4])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                Circle()
                                    .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                    .frame(width: 20, height: 20)
                                
                                Text("Visual Motor Integration \(getScoresFromJSON()![5])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 254 / 255.0, green: 203 / 255.0, blue: 47/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Object Manipulation \(getScoresFromJSON()![6])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                
                                Spacer()
                                
                            } else {
                                Circle()
                                    .fill(Color(red: 21 / 255.0, green: 126 / 255.0, blue: 251/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Reflexes \(getPreviousScoresFromJSON()![0])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 60 / 255.0, green: 197 / 255.0, blue: 94/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Stationary \(getPreviousScoresFromJSON()![1])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 253 / 255.0, green: 149 / 255.0, blue: 38/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Locomotion \(getPreviousScoresFromJSON()![2])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 174 / 255.0, green: 88 / 255.0, blue: 218/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Movement \(getPreviousScoresFromJSON()![3])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                    .frame(width: 20, height: 20)
                                Text("Grasping \(getPreviousScoresFromJSON()![4])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                Circle()
                                    .fill(Color(red: 251 / 255.0, green: 60 / 255.0, blue: 56/255.0))
                                    .frame(width: 20, height: 20)
                                
                                Text("Visual Motor Integration \(getScoresFromJSON()![5])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Circle()
                                    .fill(Color(red: 56 / 255.0, green: 175 / 255.0, blue: 197/255.0))
                                    .frame(width: 20, height: 20)
                                
                                Text("Object Manipulation \(getPreviousScoresFromJSON()![6])")
                                    .frame(width: 80, height: 80)
                                    .font(.custom("InriaSans-Regular", size: 12))
                                
                                Spacer()
                            }
                            
                            
                        }
                        .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                        
                        
                        
                        if(sessionViewModel.medianIsChecked){
                            HStack{
                                Text("Median: \(Int(medianValBar))%")
                                    .font(.custom("InriaSans-Regular", size: 10))
                                Rectangle()
                                    .frame(width: 100, height: 2)
                                    .foregroundStyle(Color(red: 253 / 255, green: 149 / 255, blue: 38 / 255))
                                Spacer()
                            }
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                        }
                        
                        if(sessionViewModel.averageMeanIsChecked){
                            HStack{
                                Text("Mean: \(Int(meanValBar))%")
                                    .font(.custom("InriaSans-Regular", size: 10))
                                Rectangle()
                                    .frame(width: 100, height: 2)
                                    .foregroundStyle(Color(red: 56 / 255, green: 175 / 255, blue: 197 / 255))
                                Spacer()
                            }
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                        }
                        
                        if(sessionViewModel.stdDeviationIsChecked){
                            HStack {
                                Text("Standard Deviation: \(Int(deviationValBar.standardDeviation))% LHS")
                                    .font(.custom("InriaSans-Regular", size: 10))
                                
                                Rectangle()
                                    .frame(width: 5, height: 40)
                                    .foregroundStyle(Color(red: 200 / 255, green: 200 / 255, blue: 200 / 255))
                                
                                Spacer()
                            }
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                            
                            
                            HStack{
                                if(deviationValBar.variance < 50) {
                                    Text("Variance: \(Int(deviationValBar.variance))% RHS")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    Rectangle()
                                        .frame(width: 5, height: 40)
                                        .foregroundStyle(Color(red: 200 / 255, green: 200 / 255, blue: 200 / 255))
                                    
                                    Spacer()
                                } else {
                                    Text("Variance: \(Int(deviationValBar.variance))% (off chart) RHS")
                                        .font(.custom("InriaSans-Regular", size: 10))
                                    Rectangle()
                                        .frame(width: 5, height: 40)
                                        .foregroundStyle(Color(red: 200 / 255, green: 200 / 255, blue: 200 / 255))
                                    
                                    Spacer()
                                }
                            }
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                            
                            
                            
                        }
                        HStack{
                            Text("Current Session: ")
                                .font(.custom("InriaSans-Regular", size: 10))
                            Rectangle()
                                .fill(Color(red: 254 / 255, green: 203 / 255, blue: 47 / 255))
                                .frame(width: 20, height: 20)
                            
                            Spacer()
                        }
                        .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                        
                        if($sessionViewModel.strengthIsChecked.wrappedValue == true){
                            
                            HStack{
                                Text("Previous Session: ")
                                    .font(.custom("InriaSans-Regular", size: 10))
                                Triangle()
                                    .fill(Color(red: 254 / 255, green: 203 / 255, blue: 47 / 255))
                                    .frame(width: 25, height: 25)
                                
                                Spacer()
                            }
                            .frame(width: UIScreen.main.bounds.width - 50 - 160 + 75 + 75)
                        } else {
                            //Only show the triangle icon for compare when the compare box is checked.
                        }
                        
                        HStack{
                            //Left margin
                            //                            Rectangle()
                            //                                .frame(width: 100)
                            //                                .foregroundStyle(.clear)
                            Text("Remove outliers: ")
                                .frame(width: 100)
                            //.padding(50)
                            
                            RangeSliderPercentage(lowerOutliers: $scatterOutliersLowPercentage, upperOutliers: $scatterOutliersHighPercentage, flippedUpperOutliers: $scatterOutliersHighFlippedPercentage, range: 0.0...outlierMaxPercentage)
                                .frame(width: chartWidthMinusMargin)
                            if(sessionViewModel.strengthIsChecked){
                                HStack{
                                    Text("Compare")
                                        .frame(width: 100)
                                    Toggle("", isOn: $POLCompScat)
                                        .frame(width: 50)
                                }
                                
                            }
                            ZStack{
                                RoundedRectangle(cornerSize: CGSize(width: 15, height: 15))
                                    .foregroundStyle(.white)
                                    .frame(width: 50, height: 50)
                                
                                Button(action: {
                                    if(isMagnified == true){
                                        isMagnifiedPopup = true
                                    }else {
                                        isMagnifiedPopup = false
                                        
                                    }
                                    magnifiedPopupCountScat = magnifiedPopupCountScat + 1
                                    
                                    isMagnified.toggle()
                                    
                                }, label: {
                                    Image(systemName: "magnifyingglass")
                                        .font(.system(size: 35))
                                        .foregroundStyle(.orange)
                                        .padding()
                                })
                            }
                            
                            //Right margin
                            //                            Rectangle()
                            //                                .frame(width: 100)
                            //                                .foregroundStyle(.clear)
                        }
                        .frame(width: UIScreen.main.bounds.width - 50 - 160)
                        
                        Spacer()
                        
                        
                    }
                }
                
                
                
                
            }
            .padding()
            .cornerRadius(30)
            if( isMagnifiedPopup && magnifiedPopupCountScat < 2) {
                ZStack{
                    RoundedRectangle(cornerRadius: 12)
                    //.fill(Color.white)
                        .foregroundStyle(.white)
                        .opacity(1.0)
                    
                    
                    HStack{
                        Spacer()
                        Rectangle()
                            .frame(width: 35)
                            .foregroundStyle(.clear)
                        Text("""
                             The magnify button adjusts the scale of the graph to the lowest score (\(lowestScoreExact)) & highest score (\(highestScoreExact)).
                             
                             
                             """
                        )
                        .font(.custom("InriaSans-Regular",  size: 40))
                        Spacer()
                        Spacer()
                        VStack{
                            Button(action: {
                                isMagnifiedPopup = false
                            }, label: {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 50))
                                    .foregroundStyle(.orange)
                                    .padding()
                            })
                            Spacer()
                            Spacer()
                        }
                        
                        
                    }
                    
                }
                .transition(.scale)
                .animation(.easeInOut)
                .frame(width: UIScreen.main.bounds.width - 50 - 160, height:  (UIScreen.main.bounds.width - 50 - 160 + 75) / 2.0)
            }
        }
    }
}


/* Patient Profile
 Adds a Profile button in the top right
 Could be used to extend the Core Data Functionality
 
 */


extension ConfigureReportView{
    var patientProfile: some View{
        NavigationLink(destination:  Text("Basic info")) {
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

/* Pie Chart Dash -- right side
 Heres the implementation of the dash that shows up when adjusting the Pie Chart outliers
 */

struct CircleShapeHigh: View {
    
    @Binding var size: CGSize
    @Binding var outliersHigh: Double
    @Binding var outliersLow: Double
    
    @Binding var chartData: [ChartAndGraphModel]
    @State var pieHundred:Int = 3
    @State var pieTotal: Int = 100
    
    @Binding var pieOutliersHighFlippedPercentage: Double
    @Binding var pieOutliersLowPercentage: Double
    @Binding var pieOutliersHighPercentage: Double
    
    
    @State var showOutliersHighPie = false
    @State var showOutliersLowPie = false
    @State private var timer: Timer? = nil
    
    var body: some View {
        
        ZStack{
            
            // High outlier
            if(showOutliersHighPie && showOutliersLowPie == false){
                
                Path { path in
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    let radius: CGFloat = size.width / 2
                    
                    //path.move(to: center)
                    
                    
                    path.addArc(center: center, radius: radius, startAngle: .degrees(0), endAngle: .degrees(360), clockwise: false)
                    
                    
                    
                }
                .stroke(Color.gray)
                .aspectRatio(contentMode: .fit)
                
                Path { path in
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    let radius: CGFloat = size.width / 2
                    
                    path.move(to: center)
                    
                    
                    path.addArc(center: center, radius: radius, startAngle: .degrees(22 + 0), endAngle: .degrees(22 + 360 * (Double(pieHundred) / Double(pieTotal)) * (outliersHigh / 100)), clockwise: false)
                    
                    path.addLine(to: center)
                    
                    
                    
                }
                .fill(Color.red)
                .aspectRatio(contentMode: .fit)
            }
            
            
            
        }
        .onAppear(){
            updatePieChart()
        }
        .onChange(of: pieOutliersHighPercentage){ newVal in
            showOutliersHighPie = true
            timer?.invalidate()
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                withAnimation(.easeOut){
                    showOutliersLowPie = false
                    showOutliersHighPie = false
                }
            }
            
        }
        
    }
    
    func updatePieChart(){
        let total = chartData.reduce(0) { $0 + 100 + ($1.categoryPercentage*0)}
        pieHundred = Int(total / chartData.count)
        
        pieTotal = total
    }
}

/* Pie Chart Dash -- left side
 Heres the implementation of the dash that shows up when adjusting the Pie Chart outliers
 */

struct CircleShapeLow: View {
    
    @Binding var size: CGSize
    @Binding var outliersHigh: Double
    @Binding var outliersLow: Double
    
    @Binding var chartData: [ChartAndGraphModel]
    @State var pieHundred:Int = 3
    @State var pieTotal: Int = 100
    
    @Binding var pieOutliersHighFlippedPercentage: Double
    @Binding var pieOutliersLowPercentage: Double
    @Binding var pieOutliersHighPercentage: Double
    
    
    @State var showOutliersHighPie = false
    @State var showOutliersLowPie = false
    @State private var timer: Timer? = nil
    
    var body: some View {
        
        ZStack{
            //Low outliers
            if(showOutliersLowPie){
                
                Path { path in
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    let radius: CGFloat = size.width / 2
                    
                    path.addArc(center: center, radius: radius, startAngle: .degrees(0), endAngle: .degrees(360), clockwise: false)
                    
                    
                }
                .stroke(Color.gray)
                .aspectRatio(contentMode: .fit)
                
                Path { path in
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    let radius: CGFloat = size.width / 2
                    if(outliersLow != 0){
                        
                        path.move(to: center)
                        
                        
                        path.addArc(center: center, radius: radius, startAngle: .degrees(22 + 0), endAngle: .degrees(22 + 360 * (Double(pieHundred) / Double(pieTotal)) * (outliersLow / 100)), clockwise: false)
                        
                        path.addLine(to: center)
                    }
                    
                }
                .fill(Color.red)
                
                .aspectRatio(contentMode: .fit)
            }
            
        }
        .onAppear(){
            updatePieChart()
        }
        
        .onChange(of: pieOutliersLowPercentage){ newVal in
            showOutliersLowPie = true
            timer?.invalidate()
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                withAnimation(.easeOut){
                    showOutliersLowPie = false
                    showOutliersHighPie = false
                }
            }
            
        }
        
        
        
    }
    
    func updatePieChart(){
        let total = chartData.reduce(0) { $0 + 100 + ($1.categoryPercentage*0)}
        pieHundred = Int(total / chartData.count)
        
        pieTotal = total
    }
}
var piePadding = 310.0


/* Pie Chart Implementation
 The pie chart outliers are implemented differently than scatter & bar
 pie uses a calculation of the data that is relative to the total data
 e.g. bar would calculate a score of 70% and have it effected by outlier by sliding to 70%
 (if pie were implemented this way, the outlier would remove a section of the pie chart that is 70%  -- much larger than intended)
 pie recalculates 70% into a slice of pie that is essentially: (total pie) / 70%, then removes that part of the pie & recalculates the total
 
 
 Pie chart consists the above outlier implementation displayed in a left & right "dash", slider views to control the outliers, and the stock SwiftUI Pie chart.
 */
extension ConfigureReportView {
    struct PieChartView: View {
        
        @State private var circleSize = CGSizeMake(100, 100)
        @Binding var pieOutliersHighFlippedPercentage: Double
        @Binding var pieOutliersLowPercentage: Double
        @Binding var pieOutliersHighPercentage: Double
        @Binding var compareSessions: Bool
        
        @State var outliersHigh: Double = 100
        @State var outliersLow: Double = 0
        @Binding var pieData: [ChartAndGraphModel]
        
        var index = 0
        
        var totalPercentage: Double {
            var total: Double  = 0.0
            
            for data in pieData {
                total += Double(data.categoryPercentage)
            }
            
            return total
        }
        
        var totalPreviousPercentage: Double {
            var prevTotal: Double = 0.0
            
            for data in pieData {
                prevTotal += Double(data.previousCategoryPercentage)
            }
            
            return prevTotal
        }
        
        var angles: [Double] {
            var computedAngles = [Double]()
            var midSectorAngle = 0.0
            let total = pieData.reduce(0, { $0 + $1.categoryPercentage })
            var partialTotal = 0
            
            for data in pieData {
                midSectorAngle = Double(partialTotal) + Double(data.categoryPercentage) / 2
                midSectorAngle *= 2 * Double.pi / Double(total)
                computedAngles.append(midSectorAngle)
                partialTotal += data.categoryPercentage
            }
            
            return computedAngles
        }
        
        
        
        var body: some View {
            
            ZStack{
                if #available(iOS 17.0, *) {
                    
//                    ForEach(pieData, id: \.id) { data in
//                        data.previousCategoryPercentage = current[index]
//                        index += 1
//                    }
                    
                    Chart(pieData) { data in
                        SectorMark(angle: .value("Pie Chart", data.categoryPercentage),
                                   angularInset: 1.7)
                        .foregroundStyle(data.color)
                        .cornerRadius(5)
                        //.foregroundStyle(by: .value("Category", data.category))
                        
                        if(compareSessions){
                            SectorMark(angle: .value("Pie Chart", data.previousCategoryPercentage),
                                       angularInset: 1.7)
                            .foregroundStyle(data.color.opacity(0.7))
                            .cornerRadius(5)
                            
                        }
                        
                    }
                    .frame(width: UIScreen.main.bounds.width - piePadding, height: UIScreen.main.bounds.width - piePadding)
                    .chartLegend(.hidden)
                    .onAppear {
                        for index in 0..<pieData.count {
                            pieData[index].angle = angles[index]
                        }
                    }
                    .chartOverlay { chartProxy in
                        GeometryReader { geometry in
                            
                            let frame = geometry[chartProxy.plotAreaFrame]
                            
                            ZStack {
                                Chart(pieData) { data in
                                    SectorMark(angle: .value("Pie Chart", data.categoryPercentage),
                                               innerRadius: .ratio(1),
                                               outerRadius: .ratio(1.4),
                                               angularInset: 1.7)
                                    .foregroundStyle(by: .value("Category", data.category))
                                    .cornerRadius(5)
                                    .annotation(position: .overlay) {
                                        Text("\(String(format: "%.2f", ((Double(data.categoryPercentage) / totalPercentage) * 100.0)))%\n\(data.categoryPercentage) pts")
                                            .bold()
                                            .padding(.bottom, 250*sin(data.angle))
                                        //.position(x: 145+75*sin(data.angle), y: 140-75*cos(data.angle))
                                    }
                                    
                                    if(compareSessions){
                                        SectorMark(angle: .value("Pie Chart", data.previousCategoryPercentage),
                                                   innerRadius: .ratio(1),
                                                   outerRadius: .ratio(1.4),
                                                   angularInset: 1.7)
                                        .foregroundStyle(by: .value("Category", data.category))
                                        .cornerRadius(5)
//                                        .annotation(position: .overlay) {
//                                            Text("\(String(format: "%.2f", ((Double(data.categoryPercentage) / totalPercentage) * 100.0)))%\n\(data.categoryPercentage) pts")
//                                                .bold()
//                                                .padding(.bottom, 250*sin(data.angle))
//                                            //.position(x: 145+75*sin(data.angle), y: 140-75*cos(data.angle))
//                                        }
                                    }
                                }
                                .chartLegend(.hidden)
                            }
                            .frame(width: UIScreen.main.bounds.width - piePadding + 70, height: UIScreen.main.bounds.width - piePadding + 70)
                            .position(x: frame.midX, y: frame.midY)
                            
                            
                            ZStack {
                                Chart(pieData) { data in
                                    SectorMark(angle: .value("Pie Chart", data.categoryPercentage),
                                               innerRadius: .ratio(1),
                                               outerRadius: .ratio(1.5),
                                               angularInset: 1.7)
                                    .foregroundStyle(by: .value("Category", data.category))
                                    .cornerRadius(5)
//                                    .annotation(position: .overlay) {
//                                        Text("\(String(format: "%.2f", ((Double(data.categoryPercentage) / totalPercentage) * 100.0)))%\n\(data.categoryPercentage) pts")
//                                            .bold()
//                                            .padding(.bottom, 250*sin(data.angle))
//                                        //.position(x: 145+75*sin(data.angle), y: 140-75*cos(data.angle))
//                                    }
                                    
                                    if(compareSessions){
                                        SectorMark(angle: .value("Pie Chart", data.previousCategoryPercentage),
                                                   innerRadius: .ratio(1),
                                                   outerRadius: .ratio(1.8),
                                                   angularInset: 1.7)
                                        .foregroundStyle(by: .value("Category", data.category))
                                        .cornerRadius(5)
                                        .annotation(position: .overlay) {
                                            Text("\(String(format: "%.2f", ((Double(data.previousCategoryPercentage) / totalPreviousPercentage) * 100.0)))%\n\(data.previousCategoryPercentage) pts")
                                                .bold()
                                                .padding(.bottom, 250*sin(data.angle))
                                                .foregroundStyle(.black.opacity(0.7))
                                            //.position(x: 145+75*sin(data.angle), y: 140-75*cos(data.angle))
                                        }
                                    }
                                }
                                .chartLegend(.hidden)
                            }
                            .frame(width: UIScreen.main.bounds.width - piePadding + 150, height: UIScreen.main.bounds.width - piePadding + 150)
                            .position(x: frame.midX, y: frame.midY)
                            
                        }
                    }
                    
                } else {
                    
                    //Currently pie chart is only available in iOS 17,
                    //If interested in device support for iOS 16 & below, implement here
                    
                }
                
                VStack {
                    Rectangle()
                        .frame(height: UIScreen.main.bounds.width - piePadding - 100)
                        .foregroundStyle(Color.clear)
                    
                    HStack{
                        CircleShapeLow(size: $circleSize, outliersHigh: $outliersHigh, outliersLow: $outliersLow, chartData: $pieData, pieOutliersHighFlippedPercentage: $pieOutliersHighFlippedPercentage, pieOutliersLowPercentage: $pieOutliersLowPercentage, pieOutliersHighPercentage: $pieOutliersHighPercentage)
                            .frame(width: 100, height: 100 )
                            .onChange(of: [pieOutliersHighFlippedPercentage, pieOutliersLowPercentage]){ newVal in
                                outliersHigh = pieOutliersHighFlippedPercentage + 50
                                outliersLow = pieOutliersLowPercentage
                            }
                        Spacer()
                        CircleShapeHigh(size: $circleSize, outliersHigh: $outliersHigh, outliersLow: $outliersLow, chartData: $pieData, pieOutliersHighFlippedPercentage: $pieOutliersHighFlippedPercentage, pieOutliersLowPercentage: $pieOutliersLowPercentage, pieOutliersHighPercentage: $pieOutliersHighPercentage)
                            .frame(width: 100, height: 100 )
                            .onChange(of: [pieOutliersHighFlippedPercentage, pieOutliersLowPercentage]){ newVal in
                                outliersHigh = pieOutliersHighFlippedPercentage + 50
                                outliersLow = pieOutliersLowPercentage
                                
                            }
                    }
                    
                }
                
            }
            
        }
        
        //        private func getSelectedPieCategory(value: Int) {
        //            var cumulativeTotal = 0
        //            let category = pieData.first { category in
        //                cumulativeTotal += category.categoryPercentage
        //                if value <= cumulativeTotal {
        //                    selectedCategory = category
        //                    return true
        //                }
        //                return false
        //            }
        //        }
        
    }
}

//Control the *total* size of the radar chart
var radarPadding = 210.0
//Control the size of the *points* of the radar chart
var radarScalar = 2.0

/* Radar chart
 
 radar chart is implemented from scratch & has a outlier mechanism that grows from the origin or concentrates from the outside.
 
 radar chart also manually implements several versions of the same graph for different cases (e.g 7 pts or 6 pts).
 the most broad case is case 7, then the cases get less complex to 3 (2 & 1 arent displayed)
 
 An angle is computed for the point, then the point is moved away from the origin based on that angle * categoryPercentage.
 When the outlier clips, the angle is recomputed and points redrawn
 
 */
struct RadarChartView: View {
    @State private var circleSize = CGSizeMake(UIScreen.main.bounds.width - radarPadding, UIScreen.main.bounds.width - radarPadding)
    
    @Binding var radarOutliersHighFlippedPercentage: Double
    @Binding var radarOutliersLowPercentage: Double
    @Binding var radarOutliersHighPercentage: Double
    @Binding var compareSessions: Bool
    
    @State var outliersHigh: Double = 100
    @State var outliersLow: Double = 0
    @Binding var radarData: [ChartAndGraphModel]
    @Binding var chartDataCompare: [ChartAndGraphModel]
    
    var body: some View {
        ZStack{
            
            Circle()
                .frame(width: UIScreen.main.bounds.width - radarPadding, height: UIScreen.main.bounds.width - radarPadding)
                .foregroundStyle(Color(red: 0.9, green: 0.9, blue: 0.9))
            
            CircleShapeRadar(size: $circleSize, outliersHigh: $outliersHigh, outliersLow: $outliersLow, chartData: $radarData, chartDataCompare: $chartDataCompare, radarOutliersHighFlippedPercentage: $radarOutliersHighFlippedPercentage, radarOutliersLowPercentage: $radarOutliersLowPercentage, radarOutliersHighPercentage: $radarOutliersHighPercentage, compareSessions: $compareSessions)
                .frame(width:  UIScreen.main.bounds.width - radarPadding, height:  UIScreen.main.bounds.width - radarPadding)
                .onChange(of: [radarOutliersHighFlippedPercentage, radarOutliersLowPercentage]){ newVal in
                    outliersHigh = radarOutliersHighFlippedPercentage + 50
                    outliersLow = radarOutliersLowPercentage
                    
                }
            
        }
        
        
    }
}

struct CircleShapeRadar: View {
    
    @Binding var size: CGSize
    @Binding var outliersHigh: Double
    @Binding var outliersLow: Double
    
    @Binding var chartData: [ChartAndGraphModel]
    @Binding var chartDataCompare: [ChartAndGraphModel]
    
    @Binding var radarOutliersHighFlippedPercentage: Double
    @Binding var radarOutliersLowPercentage: Double
    @Binding var radarOutliersHighPercentage: Double
    
    @State var showOutliersHighRadar = false
    @State var showOutliersLowRadar = false
    @State private var timer: Timer? = nil
    
    @Binding var compareSessions: Bool
    
    func calculateEndPoint(angle: Double, distance: Double, origin: (x: Double, y: Double)) -> (x: Double, y: Double) {
        let x2 = origin.x + distance * cos(angle)
        let y2 = origin.y + distance * sin(angle)
        
        return (x2, y2)
    }
    
    
    var body: some View {
        
        ZStack{
            //Low outliers
            if(chartData.count == 7) {
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point0)
                    
                }
                //.stroke(Color.purple, lineWidth: 2)
                .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 1.0))
                
                
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point0)
                    
                }
                .stroke(Color.white, lineWidth: 6)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar * 2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.purple)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    
                    
                }
                .fill(Color.red)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.cyan)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.yellow)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.blue)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.green)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.orange)
                
                
                
                //Grid
                
                //.fill(Color.red)
                //.aspectRatio(contentMode: .fit)
                
                
                if(compareSessions == true) {
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 0.0, green: 0.0, blue: 1.00, opacity: 1.0))
                    
                    /*
                     We need *2* total red radar plots to have transparence between blue and red.
                     One in the background fully opaque
                     One in the layer above the blue plot to have a view of the red plot & blue simultanously
                     */
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 0.70))
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar * 2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[6].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                }
                
            }
            
            if(chartData.count == 6) {
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point0)
                    
                }
                //.stroke(Color.purple, lineWidth: 2)
                .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 1.0))
                
                
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point0)
                    
                }
                .stroke(Color.white, lineWidth: 6)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.purple)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    
                    
                }
                .fill(Color.red)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.cyan)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.yellow)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.blue)
                
                
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.orange)
                
                
                
                //Grid
                
                //.fill(Color.red)
                //.aspectRatio(contentMode: .fit)
                
                if( compareSessions == true) {
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 0, green: 0, blue: 1.0, opacity: 1.0))
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 0.7))
                    
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[5].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                    
                    //Grid
                    
                    //.fill(Color.red)
                    //.aspectRatio(contentMode: .fit)
                    
                    
                }
                
            }
            
            
            if(chartData.count == 5) {
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    
                    
                    path.addLine(to: point0)
                    
                }
                //.stroke(Color.purple, lineWidth: 2)
                .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 1.0))
                
                
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point0)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    
                    
                    
                    path.addLine(to: point0)
                    
                }
                .stroke(Color.white, lineWidth: 6)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.purple)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    
                    
                }
                .fill(Color.red)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.cyan)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.yellow)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.green)
                
                //Grid
                
                //.fill(Color.red)
                //.aspectRatio(contentMode: .fit)
                
                if(compareSessions == true) {
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 0, green: 0.0, blue: 1.0, opacity: 1.0))
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 0.7))
                    
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point0)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        
                        
                        path.addLine(to: point0)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point0 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point0.x - 15, y: point0.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.purple)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[4].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    //Grid
                    
                    //.fill(Color.red)
                    //.aspectRatio(contentMode: .fit)
                    
                }
                
            }
            
            
            
            if(chartData.count == 4) {
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point1)
                    
                }
                //.stroke(Color.purple, lineWidth: 2)
                .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 1.0))
                
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point2)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point4)
                    
                    
                    endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addLine(to: point6)
                    
                    
                    path.addLine(to: point1)
                    
                }
                .stroke(Color.white, lineWidth: 6)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    
                    
                }
                .fill(Color.red)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.cyan)
                
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.blue)
                
                
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.orange)
                
                if compareSessions == true {
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 0, green: 0.0, blue: 1.0, opacity: 1.0))
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 0.7))
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point2)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point4)
                        
                        
                        endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addLine(to: point6)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                        
                        
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point2 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point2.x - 15, y: point2.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.cyan)
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point4 = CGPoint(x: center.x - endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point4.x - 15, y: point4.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.blue)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[3].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point6 = CGPoint(x: center.x + endpoint.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point6.x - 15, y: point6.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.orange)
                    
                    
                    
                    //Grid
                    
                    //.fill(Color.red)
                    //.aspectRatio(contentMode: .fit)
                }
                
                //Grid
                
                //.fill(Color.red)
                //.aspectRatio(contentMode: .fit)
                
            }
            
            if(chartData.count == 3) {
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point1)
                    
                    
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    
                    path.addLine(to: point1)
                    
                }
                .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 1.0))
                
                
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    
                    var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.move(to: point1)
                    
                    endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addLine(to: point3)
                    
                    
                    endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addLine(to: point5)
                    
                    
                    path.addLine(to: point1)
                    
                }
                .stroke(Color.white, lineWidth: 6)
                
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                }
                .fill(Color.red)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                    path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.yellow)
                
                
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2, y: size.height / 2)
                    
                    
                    
                    let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                    let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                    path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                    
                }
                .fill(Color.green)
                
                
                
                if (compareSessions == true) {
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    //.stroke(Color.purple, lineWidth: 2)
                    .fill(Color(red: 0, green: 0.0, blue: 1.00, opacity: 1.0))
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    .fill(Color(red: 1.0, green: 0.0, blue: 0.0, opacity: 0.7))
                    
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartData[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartData[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartData[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    
                    //Origin
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                        
                    }
                    .fill(Color.white)
                    
                    //Grid
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                        
                    }
                    .stroke(Color.white)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                        
                        
                        path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                        
                    }
                    .stroke(Color.white, lineWidth:4.0)
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        
                        var endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.move(to: point1)
                        
                        endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addLine(to: point3)
                        
                        
                        endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addLine(to: point5)
                        
                        
                        path.addLine(to: point1)
                        
                    }
                    .stroke(Color.white, lineWidth: 6)
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 45, distance: Double(chartDataCompare[0].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point1 = CGPoint(x: center.x + endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point1.x - 15, y: point1.y - 15, width: 30, height: 30))
                    }
                    .fill(Color.red)
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 0, distance: Double(chartDataCompare[1].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point3 = CGPoint(x: center.x - endpoint.x, y: center.y + endpoint.y)
                        path.addEllipse(in: CGRect(x: point3.x - 15, y: point3.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.yellow)
                    
                    
                    
                    
                    
                    Path { path in
                        
                        //Distance calibrated to 200 (multiply cat percentage by 2)
                        
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        
                        
                        
                        let endpoint = calculateEndPoint(angle: 360, distance: Double(chartDataCompare[2].categoryPercentage)*radarScalar*2, origin: (0,0))
                        let point5 = CGPoint(x: center.x, y: center.y - endpoint.y)
                        path.addEllipse(in: CGRect(x: point5.x - 15, y: point5.y - 15, width: 30, height: 30))
                        
                    }
                    .fill(Color.green)
                    
                    
                    
                }
                //Grid
                
                //.fill(Color.red)
                //.aspectRatio(contentMode: .fit)
                
            }
            
            if(chartData.count == 2 || chartData.count == 1 || chartData.count == 0) {
                
                //Origin
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 10, y: size.height / 2 - 10)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 20, height: 20))
                    
                }
                .fill(Color.white)
                
                //Grid
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 50 * radarScalar, y: size.height / 2 - 50 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 100 * radarScalar, height: 100 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 100 * radarScalar, y: size.height / 2 - 100 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 200 * radarScalar, height: 200 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 150 * radarScalar, y: size.height / 2 - 150 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 300 * radarScalar, height: 300 * radarScalar))
                    
                }
                .stroke(Color.white)
                
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - 200 * radarScalar, y: size.height / 2 - 200 * radarScalar)
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: 400 * radarScalar, height: 400 * radarScalar))
                    
                }
                .stroke(Color.white, lineWidth:4.0)
                
                
            }
            
            /*
             Outlier circles
             */
            
            if(showOutliersHighRadar){
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - ((radarOutliersHighFlippedPercentage + 50) * radarScalar * 2), y: size.height / 2 -  ((radarOutliersHighFlippedPercentage + 50) * radarScalar * 2))
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: (radarOutliersHighFlippedPercentage + 50) * radarScalar * 4, height: (radarOutliersHighFlippedPercentage + 50) * radarScalar * 4))
                    
                }
                .stroke(Color.white, lineWidth: 5.0)
                .stroke(Color.red, lineWidth: 1.0)
            }
            
            if(showOutliersLowRadar && radarOutliersLowPercentage > 2){
                Path { path in
                    
                    //Distance calibrated to 200 (multiply cat percentage by 2)
                    
                    let center = CGPoint(x: size.width / 2 - ((radarOutliersLowPercentage) * radarScalar * 2), y: size.height / 2 -  ((radarOutliersLowPercentage) * radarScalar * 2))
                    
                    
                    path.addEllipse(in: CGRect(x: center.x, y: center.y, width: (radarOutliersLowPercentage) * radarScalar * 4, height: (radarOutliersLowPercentage) * radarScalar * 4))
                    
                }
                .stroke(Color.white, lineWidth: 5.0)
                .stroke(Color.red, lineWidth: 1.0)
            }
            
        }
        
        
        .onChange(of: radarOutliersHighPercentage){ newVal in
            
            showOutliersHighRadar = true
            timer?.invalidate()
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                withAnimation(.easeOut){
                    showOutliersLowRadar = false
                    showOutliersHighRadar = false
                }
            }
            
        }
        .onChange(of: radarOutliersLowPercentage){ newVal in
            showOutliersLowRadar = true
            timer?.invalidate()
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: false){ timer in
                withAnimation(.easeOut){
                    showOutliersLowRadar = false
                    showOutliersHighRadar = false
                }
            }
            
        }
        
        
        
    }
    
    
}


//Keep Compatibility ---------------------------------------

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
                        .background(Color.green.opacity(0.75))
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

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        // Define the poitns of the triangle
        let startPoint = CGPoint(x: rect.midX, y: rect.minY)
        let endPoint = CGPoint(x: rect.minX, y: rect.maxY)
        let controlPoint = CGPoint(x: rect.maxX, y: rect.maxY)
        
        // Create the triangle path
        path.move(to: startPoint)
        path.addLine(to: endPoint)
        path.addLine(to: controlPoint)
        path.closeSubpath()
        
        return path
    }
}


/*
 Custom font
 
 Text("8/12")
 .font(.custom("InriaSans-Regular", size: 35))
 .foregroundColor(.gray)
 .bold()
 .padding()
 */


