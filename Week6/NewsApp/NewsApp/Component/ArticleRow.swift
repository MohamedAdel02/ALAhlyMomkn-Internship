//
//  ArticleRow.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import SwiftUI


struct ArticleRow: View {
    
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            thumbnail
                .frame(width: 88, height: 88)
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 4) {
                Text(article.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(3)

                HStack(spacing: 6) {
                    Text(article.source.name ?? "")
                        .fontWeight(.medium)
                    Text("·")
                    Text(article.publishedAt.toDate() ?? Date(), style: .relative)
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ArticleRow(article: MockData.mockArticle)
}

extension ArticleRow {
    
    @ViewBuilder
    var thumbnail: some View {
        if let urlToImage = article.urlToImage, let url = URL(string: urlToImage) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFill()
                default:
                    placeholder
                }
            }
        } else {
            placeholder
        }
    }

    var placeholder: some View {
        Rectangle()
            .fill(.gray.opacity(0.2))
            .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
    }
}
