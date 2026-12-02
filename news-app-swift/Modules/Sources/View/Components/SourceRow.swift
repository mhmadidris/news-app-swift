//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct SourceRow: View {
    let source: Source

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(source.name).font(.headline)
            if let description = source.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            if let country = source.country, let language = source.language {
                Text("\(country.uppercased()) • \(language.uppercased())")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}