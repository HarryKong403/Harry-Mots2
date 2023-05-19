//
//  ScreeningLocation.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 5/17/23.
//

import Foundation
import SwiftUI

struct ScreeningLocation {
    
    static let countries: [String] = NSLocale.isoCountryCodes.map { (code:String) -> String in
        let id = NSLocale.localeIdentifier(fromComponents: [NSLocale.Key.countryCode.rawValue: code])
        return NSLocale(localeIdentifier: "en_US").displayName(forKey: NSLocale.Key.identifier, value: id) ?? "Country not found for code: \(code)"
    }
        
    enum CANProvinces: String {
        case select = "Select"
        case AB = "Alberta"
        case BC = "British Columbia"
        case MB = "Manitoba"
        case NB = "New Brunswick"
        case NL = "Newfoundland and Labrador"
        case NT = "Northwest Territories"
        case NS = "Nova Scotia"
        case NU = "Nunavut"
        case ON = "Ontario"
        case PE = "Prince Edward Island"
        case QC = "Quebec"
        case SK = "Saskatchewan"
        case YT = "Yukon Territory"
        
        static let entries: [CANProvinces] = [.select, .AB, .BC, .MB, .NB, .NL, .NT, .NS, .NU, .ON, .PE, .QC, .SK, .YT]
    }
    
    enum UKProvinces: String {
        case select = "Select"
        case ENG = "England"
        case NIR = "Northern Ireland"
        case SCT = "Scotland"
        case WLS = "Wales"
        
        static let entries: [UKProvinces] = [.select, .ENG, .NIR, .SCT, .WLS]
    }
    
    enum USStates: String {
        case select = "Select"
        case AK = "Alaska"
        case AL = "Alabama"
        case AR = "Arkansas"
        case AZ = "Arizona"
        case CA = "California"
        case CO = "Colorado"
        case CT = "Connecticut"
        case DC = "District of Columbia"
        case DE = "Delaware"
        case FL = "Florida"
        case GA = "Georgia"
        case HI = "Hawaii"
        case IA = "Iowa"
        case ID = "Idaho"
        case IL = "Illinois"
        case IN = "Indiana"
        case KS = "Kansas"
        case KY = "Kentucky"
        case LA = "Louisiana"
        case MA = "Massachusetts"
        case MD = "Maryland"
        case ME = "Maine"
        case MI = "Michigan"
        case MN = "Minnesota"
        case MO = "Missouri"
        case MS = "Mississippi"
        case MT = "Montana"
        case NC = "North Carolina"
        case ND = "North Dakota"
        case NE = "Nebraska"
        case NH = "New Hampshire"
        case NJ = "New Jersey"
        case NM = "New Mexico"
        case NV = "Nevada"
        case NY = "New York"
        case OH = "Ohio"
        case OK = "Oklahoma"
        case OR = "Oregon"
        case PA = "Pennsylvania"
        case RI = "Rhode Island"
        case SC = "South Carolina"
        case SD = "South Dakota"
        case TN = "Tennessee"
        case TX = "Texas"
        case UT = "Utah"
        case VA = "Virginia"
        case VT = "Vermont"
        case WA = "Washington"
        case WI = "Wisconsin"
        case WV = "West Virginia"
        case WY = "Wyoming"

        static let entries: [USStates] = [.select, .AK, .AL, .AR, .AZ, .CA, .CO, .CT, .DC, .DE, .FL, .GA, .HI, .IA, .ID, .IL, .IN, .KS, .KY, .LA, .MA, .MD, .ME, .MI, .MN, .MO, .MS, .MT, .NC, .ND, .NE, .NH, .NJ, .NM, .NV, .NY, .OH, .OK, .OR, .PA, .RI, .SC, .SD, .TN, .TX, .UT, .VA, .VT, .WA, .WI, .WV, .WY]
    }
}
