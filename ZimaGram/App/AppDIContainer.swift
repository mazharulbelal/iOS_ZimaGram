//
//  AppDIContainer.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import SwiftUI

/// A Dependency Injection Container for managing and providing
/// instances of API clients, repositories, use cases, and views.
/// This structure helps decouple components and improve testability.
final class AppDIContainer {
  // MARK: - API Client Factory
  /// Returns an appropriate API client based on the current environment configuration.
  /// Supports both mock and live implementations.
  func makeAPIClient() -> APIClientProtocol {
    switch APIEnvironment.current {
    case .mock:
      return MockAPIClient()
    case .live(let clientType):
      switch clientType {
      case .urlSession:
        return URLSessionAPIClient()
      case .alamofire:
        return AlamofireAPIClient()
      }
    }
  }
  // MARK: - Repository Factory
  /// Provides an instance of the post repository using the current API client.
  func makePostRepository() -> PostRepository {
    return PostRepositoryImpl(apiClient: makeAPIClient())
  }
  // MARK: - View Factory
  /// Composes and returns the `ProductListView` with all dependencies injected:
  /// repository → use case → view model → SwiftUI view.
  func makeProductListView() -> some View {
    let repository = makePostRepository()
    let useCase = FetchPostsImpl(repository: repository)
    let viewModel = PostsViewModel(fetchProductsUseCase: useCase)
    return ProductListView(viewModel: viewModel)
  }
}
