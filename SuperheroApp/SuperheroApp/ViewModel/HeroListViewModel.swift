//
//  HeroListViewModel.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import Foundation
import Combine


@MainActor
class HeroListViewModel: ObservableObject {
    @Published private(set) var heroes: [Superhero] = []
    @Published private(set) var searchResults: [Superhero] = []
    @Published private(set) var isSearching: Bool = false
    @Published private(set) var state: ViewState = .idle
    @Published var searchText:String = ""
    
    private let superHerosUseCase: SuperHeroUseCaseProtocol
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    init(superHerosUseCase: SuperHeroUseCaseProtocol = SuperHeroUseCase()) {
        self.superHerosUseCase = superHerosUseCase
        setupSearch()
        Task{
            await fetchHeroes()
        }
    }
    
    private func setupSearch() {
        $searchText
            .map{$0.trimmingCharacters(in: .whitespacesAndNewlines)}
            .handleEvents(receiveOutput: { [weak self] text in
                self?.isSearching = !text.isEmpty
                if text.isEmpty {
                    self?.searchResults = []
                    self?.state = .loaded
                }
            })
            .debounce(for: .milliseconds(400), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .filter { !$0.isEmpty }
            .sink { [weak self] query in
                guard let self = self else { return }
                self.searchTask?.cancel()
                self.searchTask = Task {
                    await self.searchHeroes(query: query)
                }
            }
            .store(in: &cancellables)
    }
    
    func searchHeroes(query:String) async{
        guard !Task.isCancelled else { return }
        do {
            state = .loading
            let heroes = try await superHerosUseCase.execute(query: query)
            if Task.isCancelled { return }
            self.searchResults = heroes
            state = heroes.isEmpty ? .noResults : .searchLoaded
        } catch {
            if Task.isCancelled { return }
            state = .error(error.localizedDescription)
        }
    }
    
    func fetchHeroes() async{
        do {
            state = .loading
            let heroes = try await superHerosUseCase.execute(query: "")
            self.heroes = heroes
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
}
