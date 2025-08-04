//
//  ZimaGramApp.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 3/8/25.
//


import SwiftUI

@main
struct ZimaGramApp: App {
  private let appDIContainer = AppDIContainer()
  var body: some Scene {
    WindowGroup {
      appDIContainer.makeProductListView()
    }
  }
}
