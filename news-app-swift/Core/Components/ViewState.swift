//
//  ViewState.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

enum ViewState: Equatable {
    case idle, loading, loaded, empty
    case error(String)
}
