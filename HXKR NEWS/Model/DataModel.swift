//  DataModel.swift
//  HXKR NEWS
//
//  Created by Sagar Rai on 29/07/2025.
//

import Foundation

// Top-level response from API
struct HackerNewsResponse: Decodable {
    let hits: [Story]
}

// Story model representing individual news item
struct Story: Decodable, Identifiable {
    var id: String { return objectID } // Conforming to Identifiable using objectID
    let objectID: String
    let title: String
    let points: Int
    let url: String?
}
