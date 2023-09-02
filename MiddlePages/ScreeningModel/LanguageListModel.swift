//
//  LanguageListModel.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 8/25/23.
//

import Foundation

/* Note: List of languages is limited based on the system languages available on Apple's platform */
extension ScreeningProfile {
    
    enum Language: String {
        case arabic = "Arabic"
        case bulgarian = "Bulgarian"
        case catalan = "Catalan"
        case chinese = "Chinese"
        case chineseHon = "Chinese (Hong Kong)"
        case taiwan = "Taiwanese"
        case croatian = "Croatian"
        case czech = "Czech"
        case danish = "Danish"
        case dutch = "Dutch"
        case englishAus = "English (Austrailian)"
        case englishUK = "English (United Kingdom)"
        case englishUS = "English (United States)"
        case finnish = "Finnish"
        case frenchCan = "French (Canada)"
        case frenchFra = "French (France)"
        case german = "German"
        case greek = "Greek"
        case hebrew = "Hebrew"
        case hindi = "Hindi"
        case hungarian = "Hungarian"
        case indonesian = "Indonesian"
        case italian = "Italian"
        case japanese = "Japanese"
        case kazakh = "Kazakh"
        case korean = "Korean"
        case malay = "Malay"
        case norwegian = "Norwegian"
        case polish = "Polish"
        case portugueseBra = "Portuguese (Brazil)"
        case portuguesePor = "Portuguese (Portugal)"
        case romanian = "Romanian"
        case russian = "Russian"
        case slovak = "Slovak"
        case spanishLat = "Spanish (Latin America)"
        case spanishSpa = "Spanish (Spain)"
        case swedish = "Swedish"
        case thai = "Thai"
        case turkish = "Turkish"
        case ukrainian = "Ukrainian"
        case vietnamese = "Vietnamese"
        
        case other = "Other"
        
        static let entries: [Language] = [.arabic, .bulgarian, .catalan, .chinese, .chineseHon, .taiwan, .croatian, .czech, .danish, .dutch, .englishAus, .englishUK, .englishUS, .finnish, .frenchCan, .frenchFra, .german, .greek, .hebrew, .hindi, .hungarian, .indonesian, .italian, .japanese, .kazakh, .korean, .malay, .norwegian, .polish, .portugueseBra, .portuguesePor, .romanian, .russian, .slovak, .spanishLat, .spanishSpa, .swedish, .thai, .turkish, .ukrainian, .vietnamese, .other]
    }
}
