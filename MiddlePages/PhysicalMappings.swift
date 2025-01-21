//
//  PhysicalMappings.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 4/9/24.
//

import SwiftUI

func getScoresFromJSON() -> [Int]?{
    if let url = Bundle.main.url(forResource: "session", withExtension: "json") {
        do {
            let data = try Data(contentsOf: url)
            //Parse the JSON data
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // Extract "Scores" array from JSOn
                if let scores = json["scores"] as? [Int] {
                    return scores
                }
            }
        } catch {
            print("Error loading JSON: \(error)")
        }
    }
    return nil
}

func calculateWeakestAndStrongest(scores: [Int]) -> (String, String) {
    let categories = ["Reflexes", "Stationary", "Locomotion", "Movement", "Grasping", "Visual Motor Integration", "Object Manipulation"]
        guard !categories.isEmpty, !scores.isEmpty, categories.count == scores.count else {
        return ("Unknown", "Unknown")
    }
    
    var weakestCategory = ""
    var strongestCategory = ""
    var minScore = Int.max
    var maxScore = Int.min
    
    for (index, score) in scores.enumerated() {
        if score < minScore {
            minScore = score
            weakestCategory = categories[index]
        }
        if score > maxScore {
            maxScore = score
            strongestCategory = categories[index]
        }
    }
    
    return (weakestCategory, strongestCategory)
}


struct PhysicalMappings : View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @State private var sensorChosen: [Bool] = [false, false, false, false, false, false, false, false]
    @State private var selectedSensor = 0
    @State private var JsonScores : [Int]?
    @State private var weakestArea = ""
    @State private var strongestArea = ""
    @State private var showEditMenu = false
    @State private var isTapped = false
    //modes for selecting body parts
    @State private var predefinedMode = false;
    @State var showEnabledSensors = false
    @State var showSensorMenu = false
    
//    @State private var sensorControls = SensorControls()
    
    // hands
    @State var leftHand = false
    @State var leftWrist = false
    @State var rightHand = false
    @State var rightWrist = false
    //feet
    @State var leftFoot = false
    @State var leftAnkle = false
    @State var rightFoot = false
    @State var rightAnkle = false
    @State var showCompSettings = false
    @State var showCompareSimilar = false
    @State var showTable = false


    
   var body: some View {
       
        NavigationStack {
            ZStack {
                ScrollView {
                    VStack {
                        Text("Physical Mappings")
                            .font(.inriaBold)
                            .padding()

                        HStack {
                            Button(" Compare Similar    ") {
                                showCompareSimilar = true
                            }
                            .font(.system(size: 22))
                            .background(Color.orange)
                            .foregroundStyle(Color.black)
                            .cornerRadius(20)
                            .padding()

                            Button(" Comparison Settings   ") {
                                showCompSettings = true
                            }
                            .font(.system(size: 22))
                            .background(Color.orange)
                            .foregroundStyle(Color.black)
                            .cornerRadius(20)
                            .padding()

                            Button(" Enabled Sensors     ") {
                                showEnabledSensors.toggle()
                            }
                            .font(.system(size: 22))
                            .background(Color.orange)
                            .foregroundStyle(Color.black)
                            .cornerRadius(20)
                            .padding()

                            Button(" Edit   ") {
                                showEditMenu.toggle()
                            }
                            .font(.system(size: 22))
                            .background(Color.orange)
                            .foregroundStyle(Color.black)
                            .cornerRadius(20)
                            .padding()
                        }
                        .padding()
                        Text("** Note that this feature is more advanced than the app currently allows")
                            .font(.inria)
                            .frame(alignment: .center)
                            .padding()

                        ZStack {
                            Rectangle()
                                .fill(Color.white)
                                .frame(width: 400, height: 200)
                                .shadow(radius: 2)

                            VStack {
                                Text("Weakest Category: Large Object Manipulation ")
                                    .font(.inriaSmall)
                                    .frame(alignment: .leading)
                                    .padding()

                                Text("Strongest Category: Locomotion ")
                                    .font(.inriaSmall)
                                    .frame(alignment: .leading)
                                    .padding()
                            }
                            .frame(width: 500, height: 1)
                        }

                        HStack {
                            Spacer()
                            Button(" Sensor Table    ") {
                                showTable = true
                            }
                            .font(.system(size: 24))
                            .background(Color.gray)
                            .foregroundStyle(Color.black)
                            .cornerRadius(20)
                            .padding()
                            
                            Image("hand_draw")
                                .padding()
                                .onTapGesture {
                                    self.isTapped.toggle()
                                }
                        

                        }
                        .padding()

                        if isTapped {
                            VStack {
                                Text("Tap on a section to add a sensor")
                                    .font(.custom("InriaSans-Bold", size: 25))
                                    .background(Color.gray.opacity(0.7))
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                            }
                            .offset(x: 140, y: -50)
                        }

                        HStack {
                            VStack {
                                HStack {
                                    VStack(spacing: 0.5) {
                                        Button(action: {
                                            showSensorMenu = true
                                            sensorControls.Body[0] = true
                                        }, label: {
                                            //left hand and sensorControls.HandArr[0]
                                            Image("RightHand copy 2")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedHandArr[0] && sensorControls.Body[0] {
                                                sensorControls.HandArr[0] = newValue
                                                sensorControls.hasUpdatedHandArr[0] = true
                                            }
                                        }
                                        .offset(CGSize(width: 6.0, height: 1.0))
                                        .overlay {
                                            if sensorControls.Body[0] && !showSensorMenu {
                                                ZStack {
                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -40.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[0])")
                                                        .offset(CGSize(width: -40.0, height: 30.0))
                                                        .foregroundColor(.white)

                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 120.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[0])")
                                                        .offset(CGSize(width: 120.0, height: 30.0))
                                                        .foregroundColor(.white)

                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 28.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[0])")
                                                        .offset(CGSize(width: 28.0, height: 30.0))
                                                        .foregroundColor(.white)

                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -125.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[0])")
                                                        .offset(CGSize(width: -125.0, height: 30.0))
                                                        .foregroundColor(.white)
                                                }
                                            }
                                        }

                                        Button(action: {
                                            showSensorMenu = true
                                            sensorControls.Body[1] = true
                                        }, label: {
                                            // left wrist and sensorControls.HandArr[1]
                                            Image("RightWrist")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedHandArr[1] && sensorControls.Body[1] {
                                                sensorControls.HandArr[1] = newValue
                                                sensorControls.hasUpdatedHandArr[1] = true
                                            }
                                        }
                                        .overlay {
                                            if sensorControls.Body[1] && !showSensorMenu {
                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: -30.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[1])")
                                                    .offset(CGSize(width: -30.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: 120.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[1])")
                                                    .offset(CGSize(width: 120.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: 40.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[1])")
                                                    .offset(CGSize(width: 40.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: -120.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[1])")
                                                    .offset(CGSize(width: -120.0, height: 0.0))
                                                    .foregroundColor(.white)
                                            }
                                        }

                                        Text("L")
                                            .font(.inria.bold())
                                    }

                                    VStack(spacing: 0.5) {
                                        Button(action: {
                                            showSensorMenu = true
                                            sensorControls.Body[2] = true
                                        }, label: {
                                            //right hand and sensorControls.HandArr[2]
                                            Image("LeftHand 1")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if (!sensorControls.hasUpdatedHandArr[2] && sensorControls.Body[2]) {
                                                sensorControls.HandArr[2] = newValue
                                                sensorControls.hasUpdatedHandArr[2] = true
                                            }
                                        }
                                        .offset(CGSize(width: 9.0, height: 1.0))
                                        .overlay {
                                            if sensorControls.Body[2] && !showSensorMenu {
                                                ZStack {
                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -120.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[2])")
                                                        .offset(CGSize(width: -120.0, height: 30.0))
                                                    .foregroundColor(.white)
                                                    
                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -40.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[2])")
                                                        .offset(CGSize(width: -40.0, height: 30.0))
                                                        .foregroundColor(.white)

                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 120.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[2])")
                                                        .offset(CGSize(width: 120.0, height: 30.0))
                                                        .foregroundColor(.white)

                                                    Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 28.0, height: 30.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.HandArr[2])")
                                                        .offset(CGSize(width: 28.0, height: 30.0))
                                                        .foregroundColor(.white)
                                                }
                                            }
                                        }

                                        Button(action: {
                                            showSensorMenu = true
                                            sensorControls.Body[3] = true
                                        }, label: {
                                            // left wrist and sensorControls.HandArr[3]
                                            Image("LeftWrist")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedHandArr[3] && sensorControls.Body[3] {
                                                sensorControls.HandArr[3] = newValue
                                                sensorControls.hasUpdatedHandArr[3] = true
                                            }
                                        }
                                        .overlay {
                                            if sensorControls.Body[3] && !showSensorMenu {
                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: -30.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[3])")
                                                    .offset(CGSize(width: -30.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: 120.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[3])")
                                                    .offset(CGSize(width: 120.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: 40.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[3])")
                                                    .offset(CGSize(width: 40.0, height: 0.0))
                                                    .foregroundColor(.white)

                                                Circle()
                                                    .frame(width: 10, height: 10)
                                                    .offset(CGSize(width: -120.0, height: 0.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.HandArr[3])")
                                                    .offset(CGSize(width: -120.0, height: 0.0))
                                                    .foregroundColor(.white)
                                            }
                                        }

                                        Text("R")
                                            .font(.inria.bold())
                                    }
                                }
                                
                                // adding the feet
                                HStack {
                                    VStack(spacing : 0.7) {
                                        Button (action : {
                                            showSensorMenu = true
                                            sensorControls.Body[4] = true
                                            
                                        },
                                           label : {
                                            //left ankle and sensorControls.FootArr[0]
                                            Image("LeftFoot copy")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedFootArr[0] && sensorControls.Body[4] {
                                                sensorControls.FootArr[0] = newValue
                                                sensorControls.hasUpdatedFootArr[0] = true
                                            }
                                        }
                                        .offset(CGSize(width: 0.0, height: 6.0))
                                        .overlay {
                                            if (sensorControls.Body[4] && !showSensorMenu) {
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -110.0, height: 6.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[0])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: -110.0, height: 6.0))

                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 140.0, height: 10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[0])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: 140.0, height: 10.0))

                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -10.0, height: 10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[0])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: -10.0, height: 10.0))

                                                
                                            }
                                        }
                                        Button (action : {
                                            showSensorMenu = true
                                            sensorControls.Body[5] = true
                                            
                                        },
                                           label : {
                                            //left foot and FootArr[1]
                                            Image("LeftFoot copy 2")
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedFootArr[1] && sensorControls.Body[5] {
                                                sensorControls.FootArr[1] = newValue
                                                sensorControls.hasUpdatedFootArr[1] = true
                                            }
                                        }
                                        .overlay {
                                            if (sensorControls.Body[5] && !showSensorMenu) {
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -110.0, height: -10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[1])")
                                                    .offset(CGSize(width: -110.0, height: -10.0))
                                                    .foregroundColor(.white)
                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 140.0, height: -20.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[1])")
                                                    .offset(CGSize(width: 140.0, height: -20.0))
                                                    .foregroundColor(.white)
                                                
                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -10.0, height: -10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[1])")
                                                    .offset(CGSize(width: -10.0, height: -10.0))
                                                    .foregroundColor(.white)
                                                
                                                
                                            } // end if
                                        }
                                        Text("L")
                                            .font(.inria.bold())
                                    }
                                    VStack(spacing : 0.7){
                                        Button (action : {
                                            showSensorMenu = true
                                            sensorControls.Body[6] = true
                                            
                                        }, label : {
                                            //right ankle and FootArr[2]
                                            Image("RightFoot copy 2")
                                            
                                        })
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedFootArr[2] && sensorControls.Body[6] {
                                                sensorControls.FootArr[2] = newValue
                                                sensorControls.hasUpdatedFootArr[2] = true
                                            }
                                        }
                                        
                                        .offset(CGSize(width: 0.0, height: 6.0))
                                        .overlay {
                                            if (sensorControls.Body[6] && !showSensorMenu) {
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -140.0, height: 10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[2])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: -140.0, height: 10.0))
                                                
                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 110.0, height: 10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[2])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: 110.0, height: 10.0))
                                                
                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 5.0, height: 10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[2])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: 5.0, height: 10.0))
                                            } // end if
                                        }
                                        
                                        Button (action : {
                                            showSensorMenu = true
                                            sensorControls.Body[7] = true
                                            
                                        }, label : {
                                            //right foot and FootArr[3]
                                            Image("RightFoot copy")
                                            
                                            
                                        })
                                        .offset(CGSize(width: -2.0, height: 0.0))
                                        
                                        .onChange(of: selectedSensor) { newValue in
                                            if !sensorControls.hasUpdatedFootArr[3] && sensorControls.Body[7] {
                                                sensorControls.FootArr[3] = newValue
                                                sensorControls.hasUpdatedFootArr[3] = true
                                            }
                                        }
                                        
                                        .overlay {
                                            if (sensorControls.Body[7] && !showSensorMenu) {
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: -135.0, height: -20.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[3])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: -135.0, height: -20.0))


                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 110.0, height: -20.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[3])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: 110.0, height: -20.0))


                                                
                                                Circle()
                                                    .frame(width: 20, height : 20)
                                                    .offset(CGSize(width: 10.0, height: -10.0))
                                                    .foregroundStyle(Color.orange)
                                                Text("\(sensorControls.FootArr[3])")
                                                    .foregroundColor(.white)
                                                    .offset(CGSize(width: 10.0, height: -10.0))


                                                
                                            } // end if
                                        }
                                        Text("R")
                                            .font(.inria.bold())
                                    }
                                }
                                
                                //MARK: front and back skeletons
                                HStack {
                                    HStack(spacing: -5) {
                                        VStack(spacing: -5) {
                                            //shoulder
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[8] = true

                                            }, label: {
                                                Image("upperRightShoulder7")
                                            })
                                            .offset(x: 7, y: -12)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[0] && sensorControls.Body[8] {
                                                    sensorControls.Skeleton1[0] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[0] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[8] && !showSensorMenu {                          Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 10.0, height: -20.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[0])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 10.0, height: -20.0))
                                               }
                                            }
                                            
                                            
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[9] = true

                                            }, label: {
                                                Image("upperRight7 copy7")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[1] && sensorControls.Body[9] {
                                                    sensorControls.Skeleton1[1] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[1] = true
                                                }
                                            }
                                            .offset(x: 0.5, y: -7)
                                            .overlay {
                                                if sensorControls.Body[9] && !showSensorMenu {                          Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 5.0, height: 5.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[1])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 5.0, height: 5.0))
                                               }
                                            }
                                            
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[10] = true

                                            }, label: {
                                                Image("lowerRight7")
                                            })
                                            .offset(x: -20, y: -2)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[2] && sensorControls.Body[10] {
                                                    sensorControls.Skeleton1[2] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[2] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[10] && !showSensorMenu  {                                                  Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -2.0, height: -50.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[2])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: -2.0, height: -50.0))
                                               }
                                            }
                                        }
                                        .offset(x: 20, y: -75)
                                        
                                        VStack {
                                            VStack {

                                                    Image("neck7")
                                                    .offset(x: 0, y: 16)
                                                HStack {
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[11] = true
                                                    }, label: {
                                                        Image("rightRib")
                                                    })
                                                    .offset(x: 8, y: 8)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton1[3] && sensorControls.Body[11] {
                                                            sensorControls.Skeleton1[3] = newValue
                                                            sensorControls.hasUpdatedSkeleton1[3] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[11] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 5.0, height: 0.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton1[3])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 5.0, height: 0.0))
                                                        }
                                                    }
                                                    
                                                    
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[12] = true
                                                    }, label: {
                                                        Image("heart")
                                                    })
                                                    .offset(x: 0, y: 8)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton1[4] && sensorControls.Body[12] {
                                                            sensorControls.Skeleton1[4] = newValue
                                                            sensorControls.hasUpdatedSkeleton1[4] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[12] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton1[4])")
                                                                .foregroundColor(.white)
                                                        }
                                                    }
                                                    

                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[13] = true
                                                    }, label: {
                                                        Image("leftRib")
                                                    })
                                                    .offset(x: -8, y: 8)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton1[5] && sensorControls.Body[13] {
                                                            sensorControls.Skeleton1[5] = newValue
                                                            sensorControls.hasUpdatedSkeleton1[5] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[13] && !showSensorMenu {                 Circle()
                                                                .frame(width: 20, height: 20)
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton1[5])")
                                                                .foregroundColor(.white)
                                                        }
                                                    }
                                                    
                                                } // ribs HStack
                                                Button(action: {
                                                    showSensorMenu = true
                                                    sensorControls.Body[14] = true
                                                    
                                                }, label: {
                                                    Image("lowRib")
                                                })
                                                .onChange(of: selectedSensor) { newValue in
                                                    if !sensorControls.hasUpdatedSkeleton1[6] && sensorControls.Body[14] {
                                                        sensorControls.Skeleton1[6] = newValue
                                                        sensorControls.hasUpdatedSkeleton1[6] = true
                                                    }
                                                }
                                                .overlay {
                                                    if sensorControls.Body[14] && !showSensorMenu {                 Circle()
                                                            .frame(width: 20, height: 20)
                                                            .foregroundStyle(Color.orange)
                                                        Text("\(sensorControls.Skeleton1[6])")
                                                            .foregroundColor(.white)
                                                    }
                                                }
                                                
                                                Button(action: {
                                                    showSensorMenu = true
                                                    sensorControls.Body[15] = true
                                                }, label : {
                                                    Image("lowTorso")
                                                })
                                                .offset(x: 0, y: -8)
                                                .onChange(of: selectedSensor) { newValue in
                                                    if !sensorControls.hasUpdatedSkeleton1[7] && sensorControls.Body[15] {
                                                        sensorControls.Skeleton1[7] = newValue
                                                        sensorControls.hasUpdatedSkeleton1[7] = true
                                                    }
                                                }
                                                .overlay {
                                                    if sensorControls.Body[15] && !showSensorMenu {                 Circle()
                                                            .frame(width: 20, height: 20)
                                                            .foregroundStyle(Color.orange)
                                                        Text("\(sensorControls.Skeleton1[7])")
                                                            .foregroundColor(.white)
                                                    }
                                                }
                                            } // torso VStack
                                            
                                            VStack(spacing: -5) {
                                                HStack {
                                                    VStack {
                                                        Button(action: {
                                                            showSensorMenu = true
                                                            sensorControls.Body[16] = true

                                                        }, label: {
                                                            Image("rightQuad7 copy")

                                                        })
                                                        .offset(x:4, y: -6)
                                                        .onChange(of: selectedSensor) { newValue in
                                                            if !sensorControls.hasUpdatedSkeleton1[8] && sensorControls.Body[16] {
                                                                sensorControls.Skeleton1[8] = newValue
                                                                sensorControls.hasUpdatedSkeleton1[8] = true
                                                            }
                                                        }
                                                        .overlay {
                                                            if sensorControls.Body[16] && !showSensorMenu {                 Circle()
                                                                    .frame(width: 20, height: 20)
                                                                    .foregroundStyle(Color.orange)
                                                                    .offset(x:0, y: -3)
                                                                Text("\(sensorControls.Skeleton1[8])")
                                                                    .foregroundColor(.white)
                                                                    .offset(x:0, y: -3)
                                                            }
                                                        }
                                                        
                                                        Button(action: {
                                                            showSensorMenu = true
                                                            sensorControls.Body[17] = true
                                                            
                                                        }, label: {
                                                            Image("rightQuad7")
                                                        })
                                                        .onChange(of: selectedSensor) { newValue in
                                                            if !sensorControls.hasUpdatedSkeleton1[9] && sensorControls.Body[17] {
                                                                sensorControls.Skeleton1[9] = newValue
                                                                sensorControls.hasUpdatedSkeleton1[9] = true
                                                            }
                                                        }
                                                        .offset(x:4, y: -14)
                                                        .overlay {
                                                            if sensorControls.Body[17] && !showSensorMenu {                                                              Circle()
                                                                    .frame(width: 20, height: 20)
                                                                    .offset(CGSize(width: 0.0, height: 5.0))
                                                                    .foregroundStyle(Color.orange)
                                                                Text("\(sensorControls.Skeleton1[9])")
                                                                    .foregroundColor(.white)
                                                                    .offset(CGSize(width: 0.0, height: 5.0))
                                                            }
                                                        }
                                                    } // end quad v stack
                                                    VStack {
                                                        Button(action: {
                                                            showSensorMenu = true
                                                            sensorControls.Body[18] = true
                                                        }, label: {
                                                            Image("leftQuad7 1")
                                                        })
                                                        .offset(x: -6, y: 6)
                                                        .onChange(of: selectedSensor) { newValue in
                                                            if !sensorControls.hasUpdatedSkeleton1[10] && sensorControls.Body[18] {
                                                                sensorControls.Skeleton1[10] = newValue
                                                                sensorControls.hasUpdatedSkeleton1[10] = true
                                                            }
                                                        }
                                                        .offset(x:4, y: -14)
                                                        .overlay {
                                                            if sensorControls.Body[18] && !showSensorMenu {                                                              Circle()
                                                                    .frame(width: 20, height: 20)
                                                                    .offset(CGSize(width: 0.0, height: -4))
                                                                    .foregroundStyle(Color.orange)
                                                                Text("\(sensorControls.Skeleton1[10])")
                                                                    .foregroundColor(.white)
                                                                    .offset(CGSize(width: 0.0, height: -4))
                                                            }
                                                        }
                                                        
                                                        Button(action: {
                                                            showSensorMenu = true
                                                            sensorControls.Body[19] = true
                                                            
                                                        }, label: {
                                                            Image("leftQuad7 copy")
                                                        })
                                                        .offset(x: 0, y:-16)
                                                        .onChange(of: selectedSensor) { newValue in
                                                            if !sensorControls.hasUpdatedSkeleton1[11] && sensorControls.Body[19] {
                                                                sensorControls.Skeleton1[11] = newValue
                                                                sensorControls.hasUpdatedSkeleton1[11] = true
                                                            }
                                                        }
                                                        .overlay {
                                                            if sensorControls.Body[19] && !showSensorMenu {                                                          Circle()
                                                                    .frame(width: 20, height: 20)
                                                                    .offset(CGSize(width: 0.0, height: 5.0))
                                                                    .foregroundStyle(Color.orange)
                                                                Text("\(sensorControls.Skeleton1[11])")
                                                                    .foregroundColor(.white)
                                                                    .offset(CGSize(width: 0.0, height: 5.0))
                                                            }
                                                        }
                                                    }//end vstack
                                                }
                                                
                                                HStack {
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[20] = true

                                                    }, label: {
                                                        Image("rightCalf7")
                                                    })
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton1[12] && sensorControls.Body[20] {
                                                            sensorControls.Skeleton1[12] = newValue
                                                            sensorControls.hasUpdatedSkeleton1[12] = true
                                                        }
                                                    }
                                                    .offset(x: 0, y: -10)
                                                    .overlay {
                                                        if sensorControls.Body[20] && !showSensorMenu {
                                                            Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 0.0, height: -30.0))
                                                                .foregroundStyle(Color.orange)
                                                            
                                                            Text("\(sensorControls.Skeleton1[12])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: -30.0))
                                                        }
                                                    }
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[21] = true

                                                    }, label: {
                                                        Image("leftCalf7")
                                                    })
                                                    
                                                    .offset(x: 15, y:-13)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton1[13] && sensorControls.Body[21] {
                                                            sensorControls.Skeleton1[13] = newValue
                                                            sensorControls.hasUpdatedSkeleton1[13] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[21] && !showSensorMenu {
                                                            Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 20.0, height: -30.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton1[13])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 20.0, height: -30.0))
                                                        }
                                                    }
                                                }
                                                .offset(x: -10, y:0)
                                            }
                                            .offset(x: 1, y: -10)
                                        }
                                        
                                        VStack(spacing: -5) {
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[22] = true
                                            }, label: {
                                                Image("upperLeftShoulder7")
                                            })
                                            .offset(x:0, y: -5)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[14] && sensorControls.Body[22] {
                                                    sensorControls.Skeleton1[14] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[14] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[22] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -5, height: -10.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[14])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: -5, height: -10.0))
                                                }
                                            }
                                            
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[23] = true

                                            }, label: {
                                                Image("upperLeft7 copy7")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[15] && sensorControls.Body[23] {
                                                    sensorControls.Skeleton1[15] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[15] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[23] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -5, height: 10.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[15])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: -5, height: 10.0))
                                                }
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[24] = true

                                            }, label: {
                                                Image("lowerLeft7")
                                            })
                                            .offset(x: 23, y:0)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton1[16] && sensorControls.Body[24] {
                                                    sensorControls.Skeleton1[16] = newValue
                                                    sensorControls.hasUpdatedSkeleton1[16] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[24] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 15.0, height: -40.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton1[16])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 15.0, height: -40.0))
                                               }
                                            }
                                        }
                                        .offset(x: -30, y: -75)
                                    }
                                    
                                    
                                    //MARK: second skeleton
                                    //body starts at 25. skeleton2 starts at 0
                                    
                                    HStack(spacing: -10) {
                                        VStack(spacing: -5) {
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[25] = true

                                            }, label: {
                                                Image("rightarm7")
                                            })
                                            .offset(x: 10, y: -5)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[0] && sensorControls.Body[25] {
                                                    sensorControls.Skeleton2[0] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[0] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[25] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 25, height: 20)
                                                        .offset(CGSize(width: 10.0, height: -20.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[0])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 10.0, height: -20.0))
                                                }
                                            }
                                          
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[26] = true

                                            }, label: {
                                                Image("rightarm copy7")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[1] && sensorControls.Body[26] {
                                                    sensorControls.Skeleton2[1] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[1] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[26] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 25, height: 20)
                                                        .offset(CGSize(width: 5.0, height: 5.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[1])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 5.0, height: 5.0))
                                                }
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[27] = true

                                            }, label: {
                                                Image("rightarm1")
                                            })
                                            .offset(x:-22, y:0)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[2] && sensorControls.Body[27] {
                                                    sensorControls.Skeleton2[2] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[2] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[27] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 0.0, height: -40.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[2])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 0.0, height: -40.0))
                                                }
                                            }
                                        }
                                        .offset(x: 20, y: -75)
                                        
                                        VStack(spacing: -1) {
                                            Image("backHead")
                                            //ribs HStack
                                            HStack{
                                                Button(action: {
                                                    showSensorMenu = true
                                                    sensorControls.Body[28] = true
                                                }, label: {
                                                    Image("backLeftRib")
                                                })
                                                .offset(x:4, y:0)
                                                .onChange(of: selectedSensor) { newValue in
                                                    if !sensorControls.hasUpdatedSkeleton2[3] && sensorControls.Body[28] {
                                                        sensorControls.Skeleton2[3] = newValue
                                                        sensorControls.hasUpdatedSkeleton2[3] = true
                                                    }
                                                }
                                                .overlay {
                                                    if sensorControls.Body[28] && !showSensorMenu {                                                      Circle()
                                                            .frame(width: 20, height: 20)
                                                            .offset(CGSize(width: 0.0, height: -40.0))
                                                            .foregroundStyle(Color.orange)
                                                        Text("\(sensorControls.Skeleton2[3])")
                                                            .foregroundColor(.white)
                                                            .offset(CGSize(width: 0.0, height: -40.0))
                                                    }
                                                }
                                                
                                                
                                                Button(action: {
                                                    showSensorMenu = true
                                                    sensorControls.Body[29] = true
                                                }, label: {
                                                    Image("backRightRib")
                                                })
                                                .offset(x:-4, y:0)
                                                .onChange(of: selectedSensor) { newValue in
                                                    if !sensorControls.hasUpdatedSkeleton2[4] && sensorControls.Body[29] {
                                                        sensorControls.Skeleton2[4] = newValue
                                                        sensorControls.hasUpdatedSkeleton2[4] = true
                                                    }
                                                }
                                                .overlay {
                                                    if sensorControls.Body[29] && !showSensorMenu {                                                      Circle()
                                                            .frame(width: 20, height: 20)
                                                            .offset(CGSize(width: 0.0, height: -40.0))
                                                            .foregroundStyle(Color.orange)
                                                        Text("\(sensorControls.Skeleton2[4])")
                                                            .foregroundColor(.white)
                                                            .offset(CGSize(width: 0.0, height: -40.0))
                                                    }
                                                }

                                                
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[30] = true
                                            }, label: {
                                                Image("spine")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[5] && sensorControls.Body[30] {
                                                    sensorControls.Skeleton2[5] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[5] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[30] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 0.0, height: -40.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[5])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 0.0, height: -40.0))
                                                }
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[31] = true
                                                
                                            }, label: {
                                                Image("backLowerBody")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[6] && sensorControls.Body[31] {
                                                    sensorControls.Skeleton2[6] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[6] = true
                                                }
                                            }
                                            
                                            .overlay {
                                                if sensorControls.Body[31] && !showSensorMenu {                                   Circle()
                                                        .frame(width: 30, height: 30)
                                                        .offset(CGSize(width: 5.0, height: 10.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[6])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 5.0, height: 10.0))
                                                }
                                            }
                                        
                                            
                                            VStack(spacing: -5) {
                                                //upper quads hstack
                                                HStack{
                                                    Button(action:{
                                                        showSensorMenu = true
                                                        sensorControls.Body[32] = true
                                                    }, label:{
                                                        Image("rightQuad 2")
                                                    })
                                                    .offset(x:3, y:-1)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[7] && sensorControls.Body[32] {
                                                            sensorControls.Skeleton2[7] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[7] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[32] && !showSensorMenu {                                                      Circle()
                                                                .frame(width: 20, height: 20)
                                                                .foregroundStyle(Color.orange)
                                                                .offset(CGSize(width: 0.0, height: -3))

                                                            Text("\(sensorControls.Skeleton2[7])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: -3))
                                                        }
                                                    }
                                                    Button(action:{
                                                        showSensorMenu = true
                                                        sensorControls.Body[33] = true
                                                    }, label:{
                                                        Image("leftQuad 2")
                                                    })
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[8] && sensorControls.Body[33] {
                                                            sensorControls.Skeleton2[8] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[8] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[33] && !showSensorMenu {                                                      Circle()
                                                                .frame(width: 20, height: 20)
                                                                .foregroundStyle(Color.orange)
                                                                .offset(CGSize(width: 0.0, height: -3))

                                                            Text("\(sensorControls.Skeleton2[8])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: -3))
                                                        }
                                                    }
                                                }
                                                HStack{
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[34] = true

                                                    }, label: {
                                                        Image("rightQuad copy")
                                                    })
                                                    .offset(x: 3, y:0)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[9] && sensorControls.Body[34] {
                                                            sensorControls.Skeleton2[9] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[9] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[34] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 0.0, height: 5.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton2[9])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: 5.0))

                                                       }
                                                    }
                                                    
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[35] = true

                                                    }, label: {
                                                        Image("leftQuad copy")
                                                    })
                                                    .offset(x: 0, y: 0)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[10] && sensorControls.Body[35] {
                                                            sensorControls.Skeleton2[10] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[10] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[35] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 0.0, height: 5.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton2[10])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: 5.0))

                                                        }
                                                    }
                                                }
                                                HStack {
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[36] = true

                                                    }, label: {
                                                        Image("rightCalf")
                                                    })
                                                    .offset(x: -3, y: 2)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[11] && sensorControls.Body[36] {
                                                            sensorControls.Skeleton2[11] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[11] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[36] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 0.0, height: -30.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton2[11])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: -30.0))

                                                       }
                                                    }
                                                    
                                                    Button(action: {
                                                        showSensorMenu = true
                                                        sensorControls.Body[37] = true

                                                    }, label: {
                                                        Image("leftCalf")
                                                    })
                                                    .offset(x: 5, y: -2)
                                                    .onChange(of: selectedSensor) { newValue in
                                                        if !sensorControls.hasUpdatedSkeleton2[12] && sensorControls.Body[37] {
                                                            sensorControls.Skeleton2[12] = newValue
                                                            sensorControls.hasUpdatedSkeleton2[12] = true
                                                        }
                                                    }
                                                    .overlay {
                                                        if sensorControls.Body[37] && !showSensorMenu {                                                              Circle()
                                                                .frame(width: 20, height: 20)
                                                                .offset(CGSize(width: 0.0, height: -30.0))
                                                                .foregroundStyle(Color.orange)
                                                            Text("\(sensorControls.Skeleton2[12])")
                                                                .foregroundColor(.white)
                                                                .offset(CGSize(width: 0.0, height: -30.0))

                                                        }
                                                    }
                                                    
                                                }
                                                .offset(x: -7, y: 0)
                                            }
                                        }
                                        
                                        //left arm
                                        VStack {
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[38] = true

                                            }, label: {
                                                Image("leftarm7")
                                            })
                                            .offset(x: -1, y: 9)
                                            .onChange(of: selectedSensor) { newValue in
                                                if  !sensorControls.hasUpdatedSkeleton2[13] && sensorControls.Body[38] {
                                                    sensorControls.Skeleton2[13] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[13] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[38] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -5.0, height: 0.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[13])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: -5.0, height: 0.0))
                                                }
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[39] = true

                                            }, label: {
                                                Image("leftarm copy7")
                                            })
                                            .onChange(of: selectedSensor) { newValue in
                                                if  !sensorControls.hasUpdatedSkeleton2[14] && sensorControls.Body[39] {
                                                    sensorControls.Skeleton2[14] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[14] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[39] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: -5.0, height: 10.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[14])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: -5.0, height: 10.0))
                                                }
                                            }
                                            Button(action: {
                                                showSensorMenu = true
                                                sensorControls.Body[40] = true

                                            }, label: {
                                                Image("leftarm1")
                                            })
                                            .offset(x: 22, y: -10)
                                            .onChange(of: selectedSensor) { newValue in
                                                if !sensorControls.hasUpdatedSkeleton2[15] && sensorControls.Body[40] {
                                                    sensorControls.Skeleton2[15] = newValue
                                                    sensorControls.hasUpdatedSkeleton2[15] = true
                                                }
                                            }
                                            .overlay {
                                                if sensorControls.Body[40] && !showSensorMenu {                                                      Circle()
                                                        .frame(width: 20, height: 20)
                                                        .offset(CGSize(width: 5.0, height: -50.0))
                                                        .foregroundStyle(Color.orange)
                                                    Text("\(sensorControls.Skeleton2[15])")
                                                        .foregroundColor(.white)
                                                        .offset(CGSize(width: 5.0, height: -50.0))
                                                }
                                            }
                                        }
                                        .offset(x: -20, y: -70)
                                    }
                                    .padding()
                                    
                                }
                                //MARK: end front and back skeletons
                                
                                
                                Spacer()
                            }
                        }
                    }
                }
                .navigationDestination(isPresented: $showCompareSimilar) {
                    //CompareSimilar()
                }
                .navigationDestination(isPresented: $showCompSettings) {
                    //ComparisonSettings()
                }


                if showEnabledSensors {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture {
                            // Dismiss the menu when tapping outside of it
                            showEnabledSensors = false
                        }
                    
//                    EnabledSensors()
//                        .frame(width: 280, height: 500)
//                    //    .background(Color.white)
//                        .cornerRadius(10)
                }

                if showEditMenu {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture {
                            // Dismiss the menu when tapping outside of it
                            showEditMenu = false
                        }
                    
//                    EditMenu()
//                        .frame(width: 280, height: 500)
//                        .background(Color.white)
//                        .cornerRadius(10)
                }
                
                if showSensorMenu {
                    Color.black.opacity(0.5)
                        .edgesIgnoringSafeArea(.all)
                        .onTapGesture {
                            showSensorMenu = false
                        }
                    

                    VStack {
//                        SensorMenu(sensorChosen: $sensorChosen, selectedSensor: $selectedSensor, sensorControls: $sensorControls)
//                            .frame(width: 500, height: 700)
//                            .cornerRadius(10)
//                            .background(Color.white)
//                            .shadow(radius: 20)
                    }
                }
                
                if showTable {
                    Color.black.opacity(0.5)
                        .edgesIgnoringSafeArea(.all)
                        .onTapGesture {
                            showTable = false
                        }
                    

                    VStack {
                        SensorTable(sensorControls: $sensorControls)
                            .frame(width: 500, height: 700)
                            .cornerRadius(10)
                            .background(Color.white)
                            .shadow(radius: 20)
                    }
                } // table view
                
            }
        }
    }
}
    
    
    struct PhysicalMappingsPreview: PreviewProvider {
        static var previews: some View {
            PhysicalMappings()
        }
    }
    #Preview {
        EditMenu()
    }
