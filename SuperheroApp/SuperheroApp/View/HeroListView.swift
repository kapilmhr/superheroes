//
//  HeroListView.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import SwiftUI

struct HeroListView: View {
    @StateObject var viewModel : HeroListViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView()
                case .noResults:
                    NoResultsView(searchText: viewModel.searchText)
                case .error(let message):
                    ErrorView(errorMessage: message)
                case .loaded:
                    listView(heroes: viewModel.heroes)
                case .searchLoaded:
                    listView(heroes: viewModel.searchResults)
                }
            }
            .toolbarBackground(Color.red, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .searchable(text: $viewModel.searchText)
            
        }
    }
}

private func listView(heroes: [Superhero]) -> some View {
    List {
        ForEach(heroes) { hero in
            ZStack {
                NavigationLink(destination: HeroDetailView(hero: hero)) {
                    EmptyView()
                }
                .opacity(0)
                HeroRowView(hero: hero)
            }
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
        }
    }
    .listStyle(PlainListStyle())
}

struct HeroRowView: View {
    let hero: Superhero
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: hero.images.xs)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                } placeholder: {
                    ProgressView()
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(hero.name)
                        .font(.headline)
                        .foregroundColor(.red)
                        .accessibilityLabel(hero.name)
                    
                    Text(hero.biography.fullName)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .accessibilityLabel(hero.biography.fullName)
                }
                
                Spacer()
            }
            .padding(.all, 4)
            
            Rectangle()
                .frame(height: 1)
                .foregroundColor(Color.gray.opacity(0.3))
                .edgesIgnoringSafeArea(.horizontal)
        }
        .listRowInsets(EdgeInsets()) // Removes default insets
    }
}

#Preview {
    HeroRowView(hero: Superhero.mock)
}
