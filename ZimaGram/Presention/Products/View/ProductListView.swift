//
//  ProductListView.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.

import SwiftUI

struct ProductListView: View {
  @StateObject private var viewModel: PostsViewModel
  init(viewModel: PostsViewModel) {
    _viewModel = StateObject(wrappedValue: viewModel)
  }
  var body: some View {
    NavigationStack {
      Group {
        if let error = viewModel.errorMessage {
          ErrorView(message: error) {
            viewModel.refresh()
          }
        } else {
          listView
          if viewModel.isLoading && !viewModel.posts.isEmpty {
            LoadingRow()
          }
        }
      }
      .refreshable {
        viewModel.refresh()
      }
      .onAppear {
        if viewModel.posts.isEmpty {
          viewModel.fetch()
        }
      }
      .navigationTitle("ZimaGram")
    }
  }
  private var listView: some View {
    List(viewModel.posts) { post in
      PostRowView(post: post)
        .onAppear {
          viewModel.loadMoreIfNeeded(current: post)
        }
    }
    .listStyle(.plain)
  }
}

#Preview {
  AppDIContainer().makeProductListView()
}
