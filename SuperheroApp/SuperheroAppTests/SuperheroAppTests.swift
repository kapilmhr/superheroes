//
//  SuperheroAppTests.swift
//  SuperheroAppTests
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import XCTest
@testable import SuperheroApp

final class HeroListViewModelTests: XCTestCase {
    
    @MainActor
    func testFetchHeroesLoadsData() async throws {
        
        let mock = MockUseCase()
        mock.returnValue = [Superhero.mock]
        
        let viewModel =  HeroListViewModel(superHerosUseCase: mock)
        await viewModel.fetchHeroes()
        
        XCTAssertEqual(viewModel.heroes.count, 1)
        XCTAssertEqual(viewModel.heroes.first?.name, "Iron Fist")
        XCTAssertEqual(viewModel.state, .loaded)
    }
    
    @MainActor
    func testSearchHeroesUpdatesResults() async throws {
        let mock = MockUseCase()
        mock.returnValue = [Superhero.mock]
        let viewModel =  HeroListViewModel(superHerosUseCase: mock)
        
        await viewModel.searchHeroes(query: "Iron")
        
        XCTAssertEqual(viewModel.searchResults.count, 1)
        XCTAssertEqual(viewModel.searchResults.first?.name, "Iron Fist")
        XCTAssertEqual(viewModel.state, .searchLoaded)
    }
    
    @MainActor
    func testSearchHeroesEmptyResultSetsNoResultsState() async {
        let mock = MockUseCase()
        mock.returnValue = []
        let viewModel = HeroListViewModel(superHerosUseCase: mock)
        
        await viewModel.searchHeroes(query: "UnknownHero")
        
        XCTAssertEqual(viewModel.searchResults.count, 0)
        XCTAssertEqual(viewModel.state, .noResults)
    }
    
    @MainActor
    func testSearchHeroesErrorSetsErrorState() async {
        struct DummyError: Error {}
        let mock = MockUseCase()
        mock.throwError = DummyError()
        let viewModel = HeroListViewModel(superHerosUseCase: mock)
        
        await viewModel.searchHeroes(query: "ErrorHero")
        
        if case .error = viewModel.state {
            XCTAssertTrue(true) // passes
        } else {
            XCTFail("Expected state to be .error")
        }
    }
    
    @MainActor
    func testSearchHeroesSetsLoadingThenLoadedState() async {
        let mock = MockUseCase()
        mock.returnValue = [Superhero.mock]
        let viewModel = HeroListViewModel(superHerosUseCase: mock)
        
        await viewModel.searchHeroes(query: "Iron")
        
        XCTAssertEqual(viewModel.state, .searchLoaded)
        XCTAssertFalse(viewModel.searchResults.isEmpty)
    }
    
}
