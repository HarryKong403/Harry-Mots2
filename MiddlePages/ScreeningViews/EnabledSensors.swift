//
//  EnabledSensors.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 6/17/24.
//

import SwiftUI

struct EnabledSensors: View {
    @State var sensorData: [(String, Int)] = [
        ("Sensor 1", 100),
        ("Sensor 2", 70),
        ("Sensor 3", 80),
        ("Sensor 4", 20),
        ("Sensor 5", 60),
        ("Sensor 6", 25),
        ("Sensor 7", 10),
        ("Sensor 8", 3)
    ]
    @State var images = ["greenBattery", "yellowBattery", "redBattery"]
    
    var body: some View {
        ScrollView {
            VStack {
                Spacer()
                ForEach(sensorData, id: \.0) { sensor in
                    BatteryView(sensorName: sensor.0, sensorValue: sensor.1, images: self.images)
                }
                Spacer()
            }
            //.padding(32)
            .background(Color.gray.opacity(0.99))
            
            .edgesIgnoringSafeArea(.all)
        }
    }
}
