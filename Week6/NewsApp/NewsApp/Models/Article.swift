//
//  Article.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

struct ArticlesResponse: Codable, Hashable {
    let articles: [Article]
}

struct Article: Codable, Hashable, Identifiable {
    
    let source: ArticleSource
    let author: String?
    let title: String
    let description: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: String
    let content: String?
    
    var id: String { url ?? title }
}


struct ArticleSource: Codable, Hashable {
    
    let id: String?
    let name: String?
}

extension Article {
    var cleanedContent: String? {
        guard let content else { return nil }

        let markers = ["...", "…"]
        for marker in markers {
            if let range = content.range(of: marker, options: .backwards) {
                let trimmed = content[..<range.lowerBound]
                    .trimmingCharacters(in: .whitespacesAndNewlines)
                return trimmed + "."
            }
        }
        return content
    }
}
