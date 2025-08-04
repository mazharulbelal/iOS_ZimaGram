//
//  PostDTO.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation

/// Data Transfer Object representing a single post returned from the API.
/// This model mirrors the JSON structure received from the backend.
struct PostDTO: Decodable {
  let id: Int
  let title: String
  let body: String
  let tags: [String]
  let reactions: ReactionsDTO
  let views: Int
  let userId: Int
}

/// Data Transfer Object representing reactions associated with a post.
/// Nested inside `PostDTO`.
struct ReactionsDTO: Decodable {
  let likes: Int
  let dislikes: Int
}

/// Top-level DTO for decoding a paginated or grouped post response from the API.
/// Typically used in the response body like `{ "posts": [...] }`.
struct ProductResponseDTO: Decodable {
  let posts: [PostDTO]
}
