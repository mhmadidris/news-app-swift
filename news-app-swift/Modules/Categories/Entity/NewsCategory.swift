//
//  NewsCategory.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

enum NewsCategory: String, CaseIterable, Identifiable, Hashable {
    case business, entertainment, general, health, science, sports, technology

    var id: String { rawValue }
    var title: String { rawValue.capitalized }

    var icon: String {
        switch self {
        case .business:      "briefcase"
        case .entertainment: "film"
        case .general:       "newspaper"
        case .health:        "heart"
        case .science:       "atom"
        case .sports:        "trophy"
        case .technology:    "cpu"
        }
    }

    var color: Color {
        switch self {
        case .business:      .blue
        case .entertainment: .pink
        case .general:       .gray
        case .health:        .red
        case .science:       .teal
        case .sports:        .green
        case .technology:    .purple
        }
    }
}