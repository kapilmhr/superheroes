//
//  Mocks.swift
//  SuperheroAppTests
//
//  Created by Kapil Maharjan on 31/5/2025.
//

import Foundation
@testable import SuperheroApp

final class MockAPIService: APIServiceProtocol {
    func fetchSuperHeroes(name: String?) async throws -> [Superhero] {
        return [Superhero.mock]
    }
}

final class MockRepository: SuperHeroRepositoryProtocol {
    func fetchHeroes(name: String?) async throws -> [Superhero] {
        return [Superhero.mock]
    }
}

class MockUseCase: SuperHeroUseCaseProtocol {
    var executeCalled = false
    var returnValue: [Superhero] = []
    var throwError: Error?
    
    func execute(query: String?) async throws -> [Superhero] {
        executeCalled = true
        if let error = throwError {
            throw error
        }
        return returnValue
    }
}
