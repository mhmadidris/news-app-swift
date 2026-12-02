//
//  AppConfig.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import Foundation

enum AppConfig {
    static var newsAPIKey: String {
        Bundle.main.object(forInfoDictionaryKey: "NEWS_API_KEY") as? String ?? ""
    }
}
