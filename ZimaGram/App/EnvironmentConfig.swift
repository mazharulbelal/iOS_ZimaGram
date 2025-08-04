//
//  APIEnvironment.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation

/// Represents the type of API environment used in the app.
enum APIEnvironmentType {
  /// Live environment with a specified networking client.
  case live(URLClientType)
  /// Mock environment for testing and development without real network calls.
  case mock
  /// Supported client types for live API networking.
  enum URLClientType {
    case urlSession
    case alamofire
  }
}

/// A global configuration struct to manage and access the current API environment.
/// This allows you to easily switch between mock and live modes at runtime.
struct APIEnvironment {
  static var current: APIEnvironmentType = .live(.alamofire)
}
