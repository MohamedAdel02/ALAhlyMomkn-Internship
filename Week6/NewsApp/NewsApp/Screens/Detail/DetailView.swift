//
//  DetailView.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import SwiftUI

struct DetailView: View {
    
    let article: Article
    
    var body: some View {

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                articleImage
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(article.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    articleInfo
                    
                    if let description = article.description {
                        Text(description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    if let content = article.cleanedContent {
                        Text(content)
                            .padding(.top, 5)
                    }
                    
                    articleLink
                        .padding(.top, 12)
                }
                .padding(.horizontal, 15)
                .padding(.vertical, 10)
            }
        }
        .navigationTitle(article.source.name ?? "Article")
        .navigationBarTitleDisplayMode(.inline)
    }
    
}

#Preview {
    DetailView(article: MockData.mockArticle)
}


extension DetailView {
    
    @ViewBuilder
    var articleImage: some View {
        if let urlToImage = article.urlToImage, let url = URL(string: urlToImage) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFill()
                default:
                    imagePlaceholder
                }
            }
            .frame(height: 220)
            .clipped()
        } else {
            imagePlaceholder
                .frame(height: 220)
        }
    }

    var imagePlaceholder: some View {
        Rectangle()
            .fill(.gray.opacity(0.2))
            .overlay(Image(systemName: "photo").font(.largeTitle).foregroundStyle(.secondary))
    }

    var articleInfo: some View {
        HStack(spacing: 6) {
            if let author = article.author {
                Text(author)
                    .fontWeight(.medium)
                Text("·")
            }

            if let date = article.publishedAt.toDate() {
                Text(date, style: .date)
            }
        }
        .font(.caption)
        .foregroundStyle(.secondary)
    }

    @ViewBuilder
    var articleLink: some View {
        if let url = URL(string: article.url ?? "") {
            Link(destination: url) {
                Label("Read full article", systemImage: "safari")
                    .fontWeight(.semibold)
            }
        }
    }
    
}

