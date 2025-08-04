//
//  FetchPostsUseCase.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Combine

/// Defines the contract for the use case responsible for fetching posts.
/// Abstracts the data-fetching logic from presentation and repository layers.
protocol FetchPostsUseCase {
  /// Executes the use case to fetch posts for a given page with a limit.
  ///
  /// - Parameters:
  ///   - page: The current page index (0-based).
  ///   - limit: The maximum number of posts to fetch.
  /// - Returns: A publisher that emits an array of `Post` or an error.
  func execute(page: Int, limit: Int) -> AnyPublisher<[Post], Error>
}
