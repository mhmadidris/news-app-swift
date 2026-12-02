//
//  SplashView.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

/// Animated splash shown right after the system launch screen.
/// Logo size and position match the launch screen (UILaunchScreen in Info.plist)
/// so the hand-off looks seamless.
struct SplashView: View {
    @State private var isAnimating = false

    var body: some View {
        ZStack {
            Color(.launchBackground)

            Image(.launchLogo)
                .scaleEffect(isAnimating ? 1.0 : 0.9)
                .overlay(alignment: .bottom) {
                    Text("News App")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .fixedSize()
                        .offset(y: 56)
                        .opacity(isAnimating ? 1 : 0)
                }
        }
        .ignoresSafeArea()   // center on the full screen, like the launch screen
        .onAppear {
            withAnimation(.spring(duration: 0.6)) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    SplashView()
}
