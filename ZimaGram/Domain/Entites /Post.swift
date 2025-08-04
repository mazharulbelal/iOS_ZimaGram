//
//  Post.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
import Foundation

struct Post: Identifiable, Equatable {
  let id: Int
  let title: String
  let body: String
  let tags: [String]
  let likes: Int
  let dislikes: Int
  let views: Int
  let userId: Int
  let image: String = "https://picsum.photos/200"
}

