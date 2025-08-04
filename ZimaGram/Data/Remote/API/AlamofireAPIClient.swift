//
//  AlamofireAPIClient.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 2/8/25.
//

import Alamofire
import Combine
import Foundation

/// A concrete implementation of `APIClientProtocol` using Alamofire and Combine.
/// Supports all standard HTTP methods with optional body and headers.
final class AlamofireAPIClient: APIClientProtocol {
  
  /// Makes a network call using Alamofire and publishes the decoded response.
  ///
  /// - Parameters:
  ///   - request: An `APIRequest` containing all necessary request data (URL, method, headers, body).
  ///   - responseType: The expected `Decodable` response type.
  /// - Returns: A `Publisher` that emits the decoded object or an error.
  func call<T: Decodable>(_ request: APIRequest, responseType: T.Type) -> AnyPublisher<T, Error> {
    
    let method = Alamofire.HTTPMethod(rawValue: request.method.rawValue)
    let headers = HTTPHeaders(request.headers ?? [:])
    var parameters: Parameters?
    
    // Convert body to dictionary for Alamofire
    if let body = request.body {
      parameters = try? body.asDictionary()
    }
    
    // GET uses URL encoding, others use JSON encoding
    let encoding: ParameterEncoding = (method == .get) ? URLEncoding.default : JSONEncoding.default
    
    // Wrap in Future for Combine support
    return Future<T, Error> { promise in
      AF.request(
        request.url,
        method: method,
        parameters: parameters,
        encoding: encoding,
        headers: headers
      )
      .validate()
      .responseDecodable(of: T.self) { response in
        switch response.result {
        case .success(let decoded):
          promise(.success(decoded))
        case .failure(let afError):
          promise(.failure(APIClientError.networkError(afError)))
        }
      }
    }
    .receive(on: DispatchQueue.main)
    .eraseToAnyPublisher()
  }
}

/// Defines common errors for API client usage.
enum APIClientError: LocalizedError {
  case invalidHTTPMethod
  case networkError(AFError)
  
  var errorDescription: String? {
    switch self {
    case .invalidHTTPMethod:
      return "Invalid HTTP method."
    case .networkError(let afError):
      return afError.localizedDescription
    }
  }
}


/// Helper extension to convert any `Encodable` object to `[String: Any]` dictionary.
/// Useful for sending request body data using Alamofire.
extension Encodable {
  func asDictionary() throws -> [String: Any] {
    let data = try JSONEncoder().encode(self)
    let jsonObject = try JSONSerialization.jsonObject(with: data)
    guard let dict = jsonObject as? [String: Any] else {
      throw NSError(
        domain: "EncodingError",
        code: -1,
        userInfo: [NSLocalizedDescriptionKey: "Failed to convert Encodable to dictionary"]
      )
    }
    return dict
  }
}
