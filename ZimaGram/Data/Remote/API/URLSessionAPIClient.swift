
//
//  URLSessionAPIClient.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation
import Combine

/// An implementation of `APIClientProtocol` using `URLSession` and Combine.
/// Supports GET, POST, PUT, DELETE methods with optional headers, query parameters, and body.
final class URLSessionAPIClient: APIClientProtocol {
  /// Executes a network request and decodes the response into the specified `Decodable` type.
  ///
  /// - Parameters:
  ///   - request: The APIRequest containing URL, method, headers, query parameters, and body.
  ///   - responseType: The type conforming to `Decodable` expected in response.
  /// - Returns: A Combine publisher emitting the decoded object or an error.
  func call<T: Decodable>(_ request: APIRequest, responseType: T.Type) -> AnyPublisher<T, Error> {
    // Build URL with query parameters if any
    var components = URLComponents(string: request.url)!
    components.queryItems = request.queryItems
    // Create URLRequest and set HTTP method, headers, cache policy
    var urlRequest = URLRequest(url: components.url!)
    urlRequest.httpMethod = request.method.rawValue
    urlRequest.allHTTPHeaderFields = request.headers
    urlRequest.cachePolicy = request.cachePolicy
    // Encode and attach HTTP body if present
    if let body = request.body {
      urlRequest.httpBody = try? JSONEncoder().encode(body)
      urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
    }
    
    // Perform the network call using URLSession's Combine publisher
    return URLSession.shared.dataTaskPublisher(for: urlRequest)
      .map(\.data)
      .decode(type: T.self, decoder: JSONDecoder())
      .receive(on: DispatchQueue.main)
      .eraseToAnyPublisher()
  }
}
