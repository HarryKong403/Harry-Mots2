//
//  TutorialModel.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/17/22.
//

import Foundation
import SwiftUI

final class TutorialViewModel: ObservableObject {
  @Published var tutorials: [Tutorial] = load("tutorialData.json")
}

func load<T: Decodable>(_ filename: String) -> T {
  let data: Data

  guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
  else {
    fatalError("Couldn't find \(filename) in main bundle.\n ")
  }

  do {
    data = try Data(contentsOf: file)
  } catch {
    fatalError("Couldn't load \(filename) from main bundle:\n \(error)")
  }

  do {
    let decoder = JSONDecoder()
    return try decoder.decode(T.self, from: data)
  } catch {
    fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
  }
}
