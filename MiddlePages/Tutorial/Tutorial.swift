//
//  Tutorial.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/18/22.
//

import Foundation
import SwiftUI

struct Tutorial: Hashable, Codable, Identifiable {
  var id: Int
  var topic: String
  var pages: [Page]
}

extension Tutorial {
  struct Page: Hashable, Codable, Identifiable {
    var id: Int
    var text: String
    var subtext: String

    private var imageName: String
    var image: Image {
      Image(imageName)
    }
  }
}
