//
//  APIServiceProtocol.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import Foundation

protocol APIServiceProtocol {
    func fetchSuperHeroes(name: String?) async throws -> [Superhero]
}

enum APIError: Error {
    case invalidURL
    case networkError(underlying: Error)
    case invalidResponse(statusCode: Int)
    case decodingError(underlying: Error)
}


final class APIService: APIServiceProtocol {
    
    private let session: URLSession
    private let baseURL: URL
    
    init(
        session: URLSession = .shared,
        baseURL: URL = URL(string: "http://localhost:1337/superheroes")!
    ) {
        self.session = session
        self.baseURL = baseURL
    }
    
    func fetchSuperHeroes( name: String?) async throws -> [Superhero] {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)
        
        if let name = name, !name.trimmingCharacters(in: .whitespaces).isEmpty {
            components?.queryItems = [URLQueryItem(name: "name_like", value: name)]
        }
        
        guard let url = components?.url else {
            throw APIError.invalidURL
        }
        
        do {
            let (data, response) = try await session.data(from: url)
            
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse(statusCode: -1)
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse(statusCode: httpResponse.statusCode)
            }
            
            do {
                return try JSONDecoder().decode([Superhero].self, from: data)
            } catch {
                throw APIError.decodingError(underlying: error)
            }
        } catch {
            throw APIError.networkError(underlying: error)
        }
    }
}
