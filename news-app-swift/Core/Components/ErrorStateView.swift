//
//  ErrorStateView.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct ErrorStateView: View {
    let message: String
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Terjadi Kesalahan", systemImage: "exclamationmark.triangle")
        } description: {
            Text(message)
        } actions: {
            Button("Coba Lagi", action: retry)
                .buttonStyle(.borderedProminent)
        }
    }
}
