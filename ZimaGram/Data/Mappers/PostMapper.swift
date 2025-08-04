//
//  PostMapper.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation

/// A utility responsible for transforming `PostDTO` (data layer model)
/// into `Post` (domain or presentation layer model).
struct PostMapper { 
  /// Maps a `PostDTO` object to a `Post` model.
  ///
  /// - Parameter dto: The data transfer object fetched from the API.
  /// - Returns: A clean domain-level `Post` model.
  static func map(dto: PostDTO) -> Post {
    return Post(
      id: dto.id,
      title: dto.title,
      body: dto.body,
      tags: dto.tags,
      likes: dto.reactions.likes,
      dislikes: dto.reactions.dislikes,
      views: dto.views,
      userId: dto.userId
    )
  }
}
