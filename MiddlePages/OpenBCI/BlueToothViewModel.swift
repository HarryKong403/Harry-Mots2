//
//  BlueToothViewModel.swift
//  MiddlePages
//
//

//can connect to any bluetooth advice 

import SwiftUI
import CoreBluetooth

class BlueToothViewModel: NSObject, ObservableObject, CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            self.centralManager?.scanForPeripherals(withServices: nil)
        }
    }
    
    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        if !peripherals.contains(peripheral) {
            self.peripherals.append(peripheral)
            self.peripheralNames.append(peripheral.name ?? "unknown")
        }
    }
    
    //for board status // all data is sent in a txt file to parse
    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        if let data = characteristic.value {
            if let text = String(data: data, encoding: .utf8) {
                let lines = text.split(separator: "\n")
                
                for line in lines {
                    if line.contains("%Board =") {
                        let boardType = line.split(separator: "=").last?.trimmingCharacters(in: .whitespaces)
                        
                        if let boardType = boardType {
                            print("Board type found: \(boardType)")
                        } else {
                            print("Board type could not be determined.")
                        }
                        break
                    }
                }
            } else {
                print("Failed to decode data into a string.")
            }
        } else if let error = error {
            print("Error updating value for characteristic: \(error.localizedDescription)")
        }
    }

    
    private var centralManager: CBCentralManager?
    private var peripherals: [CBPeripheral] = []
    @Published var peripheralNames: [String] = []
    
    override init() {
        super.init()
        self.centralManager = CBCentralManager(delegate: self, queue: .main)
        
    }
    
}
