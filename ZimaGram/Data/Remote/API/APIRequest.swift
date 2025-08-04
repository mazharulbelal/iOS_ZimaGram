//
//  APIRequest.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation
/// Enum representing supported HTTP methods.
enum HTTPMethod: String {
  case GET
  case POST
  case PUT
  case DELETE
}
/// A unified and reusable model representing a network request.
/// Used by API clients to construct and execute HTTP calls.
struct APIRequest {
  /// The absolute URL string to be called.
  let url: String
  /// The HTTP method (GET, POST, etc.)
  let method: HTTPMethod
  /// Optional headers to include in the request.
  var headers: [String: String]?
  /// Optional query parameters appended to the URL for GET requests.
  var queryItems: [URLQueryItem]?
  /// Optional body (payload) for POST/PUT requests.
  var body: Encodable?
  /// URLRequest caching behavior. Default is `.useProtocolCachePolicy`.
  var cachePolicy: URLRequest.CachePolicy = .useProtocolCachePolicy
}

/// A type-erased wrapper that can hold any `Encodable` value.
///
/// Useful for storing heterogeneous types conforming to `Encodable`
/// without knowing their exact type in advance.
struct AnyEncodable: Encodable {
  private let encodeFunc: (Encoder) throws -> Void
  /// Initializes with a concrete `Encodable` instance.
  init<T: Encodable>(_ wrapped: T) {
    self.encodeFunc = wrapped.encode
  }
  /// Calls the underlying encode function.
  func encode(to encoder: Encoder) throws {
    try encodeFunc(encoder)
  }
}
