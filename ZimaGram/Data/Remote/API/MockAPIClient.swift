//
//  MockAPIClient.swift
//  ZimaGram
//
//  Created by Md Mazharul Islam on 1/8/25.
//

import Foundation
import Combine

/// A mock implementation of `APIClientProtocol` for preview, unit testing, or development purposes.
/// Returns dummy data without making any real network calls.
final class MockAPIClient: APIClientProtocol {
  /// Simulates a network call by returning predefined JSON data as a decoded object.
  func call<T: Decodable>(_ request: APIRequest, responseType: T.Type) -> AnyPublisher<T, Error> {
    let dummyJSON = """
        {
            "posts": [
                  {
                    "id": 1,
                    "title": "She patiently waited for his number to be called.",
                    "body": "She patiently waited for his number to be called. She had no desire to be there, but her mom had insisted that she go. She's resisted at first, but over time she realized it was simply easier to appease her and go. Mom tended to be that way. She would keep insisting until you wore down and did what she wanted. So, here she sat, patiently waiting for her number to be called.",
                    "tags": [
                        "mock",
                        "mystery",
                        "crime"
                    ],
                    "reactions": {
                        "likes": 999,
                        "dislikes": 99
                    },
                    "views": 9999,
                    "userId": 156
                },
            ],
            "total": 251,
            "skip": 0,
            "limit": 30
        }
        """.data(using: .utf8)!
    return Just(dummyJSON)
      .decode(type: T.self, decoder: JSONDecoder())
      .mapError { $0 }
      .receive(on: DispatchQueue.main)
      .eraseToAnyPublisher()
  }
}
