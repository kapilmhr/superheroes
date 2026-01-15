//
//  HeroRepositoryProtocol.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//


protocol SuperHeroRepositoryProtocol {
    func fetchHeroes(name: String?) async throws -> [Superhero]
}


final class SuperHeroRepository: SuperHeroRepositoryProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }
    
    func fetchHeroes( name: String?) async throws -> [Superhero] {
        let superheroes = try await apiService.fetchSuperHeroes(name: name)
        return superheroes
    }
}
