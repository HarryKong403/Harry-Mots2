//
//  SensorMenu.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 6/17/24.
//

import SwiftUI

struct SensorMenu: View {
    @Binding var sensorChosen: [Bool]
    @Binding var selectedSensor: Int
    @Binding var sensorControls: SensorControls
    @State var message: String = ""

    var body: some View {
        ScrollView {
            VStack {
                Spacer()
                ForEach(0..<sensorChosen.count, id: \.self) { index in
                    Button(action: {
                        if self.sensorChosen[index] {
                            self.message = "Sensor \(index + 1) is already in use."
                        } else {
                            sensorChosen[index] = true
                            selectedSensor = index + 1
                            self.message = ""
                        }
                    }) {
                        Text("Sensor \(index + 1)")
                            .font(.inria)
                            .foregroundColor(Color.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                    .padding(.vertical, 4)
                }
                Spacer()
                Text(message)
                    .font(.inria)
                    .padding()
                Button(action: {
                    self.resetSensors()
                    self.message = ""
                    var newControl = SensorControls()
                    sensorControls = newControl
                    //maybe set selectedSensor to -1
                    //and then in code if selectedSensor is -1, reset the variables to a new fresh instance of SensorControls
                }) {
                    Text("Reset Sensors")
                        .font(.inria)
                        .foregroundColor(Color.black)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
                .padding(.vertical, 4)
            }
            .background(Color.gray.opacity(0.99))
        }
        .edgesIgnoringSafeArea(.all)
    }

    func resetSensors() {
        self.sensorChosen = Array(repeating: false, count: self.sensorChosen.count)
    }
}
