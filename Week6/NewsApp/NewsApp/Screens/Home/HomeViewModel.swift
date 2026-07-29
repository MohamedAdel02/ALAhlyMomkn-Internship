//
//  HomeViewModel.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

@Observable
class HomeViewModel {
    
    private let repository = HomeRepository()
    var articles: [Article] = []
    var isLoading = false
    var errorMessage: String?
    
    func load() {
        
        isLoading = true
        Task {
            do {
                articles = try await repository.fetchTopHeadlines()
                //print(articles)
            } catch let error as NetworkError {
                print(error)
                errorMessage = "Couldn't load headlines: \(error)"
            }
            isLoading = false
        }
    }
}
