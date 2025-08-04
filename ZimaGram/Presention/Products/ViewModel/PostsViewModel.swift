//
//  PostsViewModel.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation
import Combine

/// ViewModel responsible for fetching and managing posts data for the UI.
/// Uses Combine to publish updates and supports pagination and error handling.
final class PostsViewModel: ObservableObject {
  // MARK: - Published properties for UI binding
  /// The array of fetched posts to be displayed.
  @Published private(set) var posts: [Post] = []
  /// Indicates if a fetch operation is currently in progress.
  @Published private(set) var isLoading = false
  /// Stores the current error message, if any.
  @Published private(set) var errorMessage: String?
  // MARK: - Private properties
  private var page = 0
  private let limit = 20
  private var hasMore = true
  private var cancellables = Set<AnyCancellable>()
  private let fetchProductsUseCase: FetchPostsUseCase
  // MARK: - Initialization
  /// Initializes the ViewModel with a `FetchPostsUseCase`.
  ///
  /// - Parameter fetchProductsUseCase: Use case instance to fetch posts.
  init(fetchProductsUseCase: FetchPostsUseCase) {
    self.fetchProductsUseCase = fetchProductsUseCase
  }
  // MARK: - Data Fetching
  /// Fetches posts for the current page if not already loading and if more data is available.
  func fetch() {
    guard !isLoading, hasMore else { return }
    isLoading = true
    errorMessage = nil
    fetchProductsUseCase.execute(page: page, limit: limit)
      .receive(on: DispatchQueue.main)
      .sink { [weak self] completion in
        guard let self = self else { return }
        self.isLoading = false
        switch completion {
        case .finished:
          break
        case .failure(let error):
          self.errorMessage = error.localizedDescription
        }
      } receiveValue: { [weak self] fetchedPosts in
        guard let self = self else { return }
        self.posts.append(contentsOf: fetchedPosts)
        self.page += 1
        self.hasMore = fetchedPosts.count == self.limit
      }
      .store(in: &cancellables)
  }
  // MARK: - Pagination Support
  /// Triggers loading more posts when the user scrolls near the bottom.
  ///
  /// - Parameter product: The currently displayed post.
  func loadMoreIfNeeded(current product: Post?) {
    guard
      let product,
      let index = posts.firstIndex(where: { $0.id == product.id }),
      index >= posts.count - 5
    else {
      return
    }
    fetch()
  }
  // MARK: - Refresh Support
  /// Clears all loaded data and resets pagination, then fetches fresh data.
  func refresh() {
    posts.removeAll()
    page = 0
    hasMore = true
    errorMessage = nil
    fetch()
  }
}
