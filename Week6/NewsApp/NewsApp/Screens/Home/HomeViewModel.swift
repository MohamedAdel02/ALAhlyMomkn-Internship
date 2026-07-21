//
//  HomeViewModel.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

@Observable
class HomeViewModel {
    
    let homeREpository = HomeRepository()
    var articles: [Article] = []
    var isLoading = false
    var errorMessage: String?
    
    func load() {
        
        isLoading = true
        Task {
            do {
                articles = try await homeREpository.fetchArticles()
                //print(articles)
            } catch {
                print(error)
                errorMessage = "Couldn't load news. Try again later"
            }
            isLoading = false
        }
    }
    
}
