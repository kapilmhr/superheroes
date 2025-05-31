//
//  FetchHeroesUseCaseProtocol.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//


protocol SuperHeroUseCaseProtocol {
    func execute(query: String?) async throws -> [Superhero]
}


final class SuperHeroUseCase: SuperHeroUseCaseProtocol {
    private let repository: SuperHeroRepositoryProtocol
    
    init(repository: SuperHeroRepositoryProtocol = SuperHeroRepository()) {
        self.repository = repository
    }
    
    func execute(query: String?) async throws -> [Superhero] {
        try await repository.fetchHeroes(name: query)
    }
}
