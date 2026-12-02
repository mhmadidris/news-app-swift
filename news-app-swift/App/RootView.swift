//
//  RootView.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct RootView: View {
    @State private var isShowingSplash = true

    var body: some View {
        ZStack {
            NavigationStack {
                CategoriesRouter.createModule()
            }

            if isShowingSplash {
                SplashView()
                    .transition(.opacity)
                    .zIndex(1)
            }
        }
        .task {
            try? await Task.sleep(for: .seconds(1.2))
            withAnimation(.easeOut(duration: 0.4)) {
                isShowingSplash = false
            }
        }
    }
}

#Preview {
    RootView()
}
