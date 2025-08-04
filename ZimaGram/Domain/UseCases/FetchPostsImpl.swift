//
//  FetchPostsImpl.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Combine

/// Concrete implementation of `FetchPostsUseCase`.
/// Delegates fetching posts to the injected `PostRepository`.
final class FetchPostsImpl: FetchPostsUseCase {
    
    /// Repository instance for accessing post data.
    private let repository: PostRepository
    
    /// Initializes with a repository instance.
    ///
    /// - Parameter repository: An object conforming to `PostRepository`.
    init(repository: PostRepository) {
        self.repository = repository
    }
    /// Executes the use case to fetch posts for the specified page and limit.
    ///
    /// - Parameters:
    ///   - page: The page index to fetch.
    ///   - limit: The number of posts per page.
    /// - Returns: A publisher that emits an array of posts or an error.
    func execute(page: Int, limit: Int) -> AnyPublisher<[Post], Error> {
        repository.fetchProducts(page: page, limit: limit)
    }
}
