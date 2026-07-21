//
//  HomeRepository.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

protocol HomeRepositoryProtocol {
    func fetchArticles() async throws -> [Article]
}

struct HomeRepository: HomeRepositoryProtocol {
    
    func fetchArticles() async throws -> [Article] {
        let data = try await NetworkManager.shared.fetchData(url: K.api)
        return try JSONDecoder().decode(ArticlesResponse.self, from: data).articles
    }
    
}
