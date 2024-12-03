//
//  SensorTable.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 7/28/24.
//

import SwiftUI

struct SensorTable: View {
    @Binding var sensorControls: SensorControls
    
    // Original data array with default BodyPart values
    let originalDataArray: [Table] = [
        Table(SensorNum: "Sensor 1", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 2", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 3", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 4", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 5", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 6", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 7", BodyPart: "N/A"),
        Table(SensorNum: "Sensor 8", BodyPart: "N/A")
    ]
    
    // Computed property to update the dataArray based on HandArr values
    var updatedDataArray: [Table] {
        var updatedArray = originalDataArray
        
        for (index, value) in sensorControls.HandArr.enumerated() {
            if value > 0 && value <= updatedArray.count {
                // Update the BodyPart based on the HandArr value
                updatedArray[value - 1].BodyPart = getHand(for: index)
            }
        }
        
        for (index, value) in sensorControls.FootArr.enumerated() {
            if value > 0 && value <= updatedArray.count {
                // Update the BodyPart based on the HandArr value
                updatedArray[value - 1].BodyPart = getFoot(for: index)
            }
        }
        
        for (index, value) in sensorControls.Skeleton1.enumerated() {
            if value > 0 && value <= updatedArray.count {
                // Update the BodyPart based on the HandArr value
                updatedArray[value - 1].BodyPart = getSkel1(for: index)
            }
        }
        
        return updatedArray
    }
    
    func getHand(for index: Int) -> String {
        switch index {
        case 0:
            return "Left Hand"
        case 1:
            return "Left Wrist"
        case 2:
            return "Right Hand"
        case 3:
            return "Right Wrist"
        default:
            return "Unknown"
        }
    }
    
    func getFoot(for index: Int) -> String {
        switch index {
        case 0:
            return "Left Ankle"
        case 1:
            return "Left Foot"
        case 2:
            return "Right Ankle"
        case 3:
            return "Right Foot"
        default:
            return "Unknown"
        }
    }
    
    func getSkel1(for index: Int) -> String {
        switch index {
        case 0:
            return "Right Shoulder"
        case 1:
            return "Right Bicep"
        case 2:
            return "Right Forearm"
        case 3:
            return "Right Pectoralis"
        case 4:
            return "Heart"
        case 5:
            return "Left Pectoralis"
        case 6:
            return "Lower Abdomen"
        case 7:
            return "Pelvic Muscle"
        case 8:
            return "Right Upper Quad"
        case 9:
            return "Right Quad"
        case 10:
            return "Left Upper Quad"
        case 11:
            return "Left Quad"
        case 12:
            return "Right Calf"
        case 13:
            return "Left Calf"
        case 14:
            return "Left Shoulder"
        case 15:
            return "Left Bicep"
        case 16:
            return "Left Forearm"
        default:
            return "Unknown"
            
        }
    }
    
    func getSkel2(for index: Int) -> String {
        switch index {
        case 0:
            return "Right Shoulder"
        case 1:
            return "Right Tricep"
        case 2:
            return "Right Posterior Forearm"
        case 3:
            return "Right Shoulder Blade"
        case 4:
            return "Left Shoulder Blade"
        case 5:
            return "Spinalis"
        case 6:
            return "Sacrum Muscles"
        case 7:
            return "Right Upper Hamstring"
        case 8:
            return "Left Upper Hamstring"
        case 9:
            return "Right Lower Hamstring"
        case 10:
            return "Left Lower Hamstring"
        case 11:
            return "Right Calf"
        case 12:
            return "Left Calf"
        case 13:
            return "Left Shoulder"
        case 14:
            return "Left Tricep"
        case 15:
            return "Left Posterior Forearm"
        default:
            return "Unknown"
        }
    }
    
    var body: some View {
            List(updatedDataArray) { item in
                HStack {
                    Text(item.SensorNum)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(item.BodyPart)
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }

    }
}

struct Table: Identifiable, Hashable {
    let id = UUID()
    let SensorNum: String
    var BodyPart: String
}

struct SensorControls { // state variables controlling when sensors show
    var hasUpdatedHandArr = [Bool](repeating: false, count: 4)
    var hasUpdatedFootArr = [Bool](repeating: false, count: 4)
    var hasUpdatedSkeleton1 = [Bool](repeating: false, count: 20)
    var hasUpdatedSkeleton2 = [Bool](repeating: false, count: 20)

    var HandArr = [Int](repeating: 0, count: 4)
    var FootArr = [Int](repeating: 0, count: 4)
    var Skeleton1 = [Int](repeating: 0, count: 20)
    var Skeleton2 = [Int] (repeating: 0, count: 20)
    // hands : 0 - 3
    //feet : 4 - 7
    //first skeleton : 8 - 25
    // second skeleton : 25 - 41
    var Body = [Bool](repeating: false, count: 43) // adding on 4 more because of shoulders
}
