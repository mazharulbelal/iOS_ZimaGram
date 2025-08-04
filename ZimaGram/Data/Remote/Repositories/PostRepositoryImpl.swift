//
//  PostRepositoryImpl.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Combine
import Foundation

/// Concrete implementation of `PostRepository` protocol.
/// Responsible for fetching posts from the API using an injected API client.
final class PostRepositoryImpl: PostRepository {
  /// The API client instance used for making network calls.
  private let apiClient: APIClientProtocol
  /// Initializes the repository with a specific API client.
  ///
  /// - Parameter apiClient: An object conforming to `APIClientProtocol`.
  init(apiClient: APIClientProtocol) {
    self.apiClient = apiClient
  }
  /// Fetches a paginated list of posts from the backend.
  ///
  /// - Parameters:
  ///   - page: The page number (0-based index).
  ///   - limit: The maximum number of posts per page.
  /// - Returns: A publisher that emits an array of domain `Post` models or an error.
  func fetchProducts(page: Int, limit: Int) -> AnyPublisher<[Post], Error> {
    let skip = page * limit
    // Construct query parameters for pagination
    let queryItems = [
      URLQueryItem(name: "limit", value: "\(limit)"),
      URLQueryItem(name: "skip", value: "\(skip)")
    ]
    // Build the APIRequest
    let request = APIRequest(
      url: APIPath.products,
      method: .GET,
      queryItems: queryItems,
      cachePolicy: .returnCacheDataElseLoad
    )
    // Perform the network call and map DTO to domain models
    return apiClient.call(request, responseType: ProductResponseDTO.self)
      .map { responseDTO in
        responseDTO.posts.map(PostMapper.map)
      }
      .eraseToAnyPublisher()
  }
}
