//
//  SuperheroAppApp.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import SwiftUI

@main
struct SuperheroAppApp: App {
    
    init() {
        setupAppearance()
    }
    
    var body: some Scene {
        WindowGroup {
            HeroListView(viewModel: HeroListViewModel())
        }
    }
    
    
    private func setupAppearance() {
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.configureWithOpaqueBackground()
        navBarAppearance.backgroundColor = UIColor.red
        navBarAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navBarAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        
        
        UINavigationBar.appearance().standardAppearance = navBarAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
        UINavigationBar.appearance().compactAppearance = navBarAppearance
        
        UINavigationBar.appearance().tintColor = .white
        UIBarButtonItem.appearance().tintColor = .white
        
        UISearchTextField.appearance().backgroundColor = .white
    }
}
