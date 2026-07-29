//
//  HomeRepository.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

struct HomeRepository {
    
    private let networkService = NetworkService()

    func fetchTopHeadlines(country: String = "us") async throws -> [Article] {
        let request = try NewsEndpoint.topHeadlines(country: country).asHTTPRequest()
        let response = try await networkService.send(request, as: ArticlesResponse.self)
        return response.articles
    }
}

