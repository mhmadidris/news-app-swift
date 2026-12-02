//
//  news_app_swiftApp.swift
//  news-app-swift
//
//  Created by Idris on 30/11/26.
//

import SwiftUI

@main
struct NewsAppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                CategoriesRouter.createModule()
            }
        }
    }
}