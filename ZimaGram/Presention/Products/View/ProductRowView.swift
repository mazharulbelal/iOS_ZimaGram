//
//  PostRowView.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//
import SwiftUI

// MARK: - Main View
struct PostRowView: View {
  let post: Post
  var body: some View {
    VStack(alignment: .leading, spacing: 16) {
      UserHeaderView(userId: post.userId, postId: post.id)
      PostContentView(title: post.title, description: post.body)
      PostImageView(urlString: post.image)
      TagListView(tags: post.tags)
      StatsRowView(likes: post.likes, dislikes: post.dislikes, views: post.views)
      Divider()
    }
    .padding()
    .background(Color(.systemBackground))
    .cornerRadius(16)
    .shadow(color: Color.primary.opacity(0.05), radius: 5, x: 0, y: 2)
  }
}

// MARK: - Avatar View
struct AvatarView: View {
  let id: Int
  var body: some View {
    Circle()
      .fill(randomColor().opacity(0.2))
      .frame(width: 40, height: 40)
      .overlay(
        Text(String(id))
          .font(.caption)
          .foregroundColor(.primary)
      )
  }
  private func randomColor() -> Color {
    let colors: [Color] = [.blue, .green, .orange, .purple, .pink, .red]
    return colors[id % colors.count]
  }
}

// MARK: - Header View
struct UserHeaderView: View {
  let userId: Int
  let postId: Int
  var body: some View {
    HStack(alignment: .top) {
      AvatarView(id: postId)
      VStack(alignment: .leading, spacing: 4) {
        Text("User #\(userId)")
          .font(.subheadline)
          .fontWeight(.semibold)
          .foregroundColor(.primary)
        Text("Just now")
          .font(.caption)
          .foregroundColor(.secondary)
      }
      Spacer()
      Image(systemName: "ellipsis")
        .rotationEffect(.degrees(90))
        .foregroundColor(.secondary)
    }
  }
}

// MARK: - Content View
struct PostContentView: View {
  let title: String
  let description: String
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(title)
        .font(.title3)
        .fontWeight(.semibold)
        .foregroundColor(.primary)
      Text(description)
        .font(.body)
        .foregroundColor(.secondary)
    }
  }
}

// MARK: - Tag List View
struct TagListView: View {
  let tags: [String]
  var body: some View {
    ScrollView(.horizontal, showsIndicators: false) {
      HStack {
        ForEach(tags, id: \.self) { tag in
          Text("#\(tag)")
            .font(.caption)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.accentColor.opacity(0.1))
            .foregroundColor(.accentColor)
            .cornerRadius(12)
        }
      }
    }
  }
}

// MARK: - Stats View
struct StatsRowView: View {
  let likes: Int
  let dislikes: Int
  let views: Int
  var body: some View {
    HStack(spacing: 24) {
      HStack {
        Image(systemName: "hand.thumbsup.fill")
          .foregroundColor(.green)
        Text("\(likes)")
      }
      HStack {
        Image(systemName: "hand.thumbsdown.fill")
          .foregroundColor(.red)
        Text("\(dislikes)")
      }
      HStack {
        Image(systemName: "eye.fill")
          .foregroundColor(.blue)
        Text("\(views)")
      }
      Spacer()
    }
    .font(.subheadline)
    .foregroundColor(.secondary)
  }
}

// MARK: - Post Image View
struct PostImageView: View {
  let urlString: String
  var body: some View {
    if let url = URL(string: urlString) {
      AsyncImage(url: url) { image in
        image
          .resizable()
          .scaledToFill()
          .frame(height: 200)
          .clipped()
          .cornerRadius(12)
      } placeholder: {
        ZStack {
          Rectangle()
            .fill(Color(.systemGray5))
            .frame(height: 200)
            .cornerRadius(12)
          ProgressView()
        }
      }
    }
  }
}
