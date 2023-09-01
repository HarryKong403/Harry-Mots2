//
//  EthnicityListModel.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 8/25/23.
//

import Foundation

extension ScreeningProfile {
    
    enum Ethnicity: String {
        case european = "European"
        case midEast_WestAsian = "Middle Eastern - Western Asian"
        case midEast_NorthAfr = "Middle Eastern - North African"
        case midEast_MidEast = "Middle Eastern"

        case african = "African"
        case african_SouthAfrican = "African - South African"

        case nativeAmerican = "Native American"

        case alaskaNative = "Alaska Native"

        case asian_EastAsian = "Asian - East Asian"
        case asian_SouthAsian = "Asian - South Asian"
        case asian_SoutheastAsian = "Asian - Southeast Asian"
        case asian_CentralAsian = "Asian - Central Asian"
        case asian_Indian = "Asian - Indian subcontinent"

        case nativeHawaiian = "Native Hawaiians"
        case otherPacificIsland = "Other Pacific Islander"

        case roma = "Roma"
        case aborigine = "Aborigine"
        case hispanic = "Hispanic"
        case mestizos = "Mestizos"
        case metis = "Métis"
        case louisianaCreole = "Louisiana Creole people"
        case mulatto = "Mulatto"
        case belizean = "Belizean"
        case puertoRican = "Puerto Rican"
        case melungeon = "Melungeon"
        
        case other = "Other"
        
        static let entries: [Ethnicity] = [.european, .midEast_WestAsian, .midEast_NorthAfr, .midEast_MidEast, .african, .african_SouthAfrican, .nativeAmerican, .alaskaNative, .asian_EastAsian, .asian_SouthAsian, .asian_SoutheastAsian, .asian_CentralAsian, .asian_Indian, .nativeHawaiian, .otherPacificIsland, .roma, .aborigine, .hispanic, .mestizos, .metis, .louisianaCreole, .mulatto, .belizean, .puertoRican, .melungeon, .other]
    }
}
