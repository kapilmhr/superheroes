//
//  ViewState.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//


enum ViewState: Equatable {
    case idle
    case loading
    case loaded
    case searchLoaded
    case noResults
    case error(String)
}
