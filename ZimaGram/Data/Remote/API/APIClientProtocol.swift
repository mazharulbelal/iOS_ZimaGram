
//
//  APIClientProtocol.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation
import Combine

/// Defines a generic protocol for making API requests.
///
/// Conforming types (e.g., `URLSessionAPIClient`, `AlamofireAPIClient`, `MockAPIClient`)
/// can provide their own implementation of how API calls are performed.
///
/// This abstraction allows you to inject different networking clients
/// (mock or live) without changing the business logic.
protocol APIClientProtocol {
  
  /// Executes a network call and returns a decoded model wrapped in a `Publisher`.
  ///
  /// - Parameters:
  ///   - request: The `APIRequest` containing URL, headers, method, and optional body.
  ///   - responseType: The expected model type conforming to `Decodable`.
  /// - Returns: A `Publisher` that emits the decoded model or an error.
  func call<T: Decodable>(
    _ request: APIRequest,
    responseType: T.Type
  ) -> AnyPublisher<T, Error>
}
