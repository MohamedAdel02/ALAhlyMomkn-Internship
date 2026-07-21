//
//  HomeView.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var viewModel = HomeViewModel()
    @State private var selectedArticle: Article?

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let errorMessage = viewModel.errorMessage, viewModel.articles.isEmpty {
                    ContentUnavailableView(
                        "Something went wrong",
                        systemImage: "wifi.slash",
                        description: Text(errorMessage)
                    )
                } else {
                    List(viewModel.articles.enumerated(), id: \.element.id) { index, article in
                                        
                        ArticleRow(article: article)
                            .listRowSeparator(.hidden, edges: index == 0 ? .top : [])
                            .listRowSeparator(.hidden, edges: index == viewModel.articles.count - 1 ? .bottom : [])
                            .onTapGesture {
                                selectedArticle = article
                            }
                    }
                    .listStyle(.plain)
                    .scrollIndicators(.hidden)
                }
            }
            .navigationTitle("News")
            .navigationDestination(item: $selectedArticle) { article in
                DetailView(article: article)
            }
            .onAppear() {
                viewModel.load()
            }
        }
    }
}

#Preview {
    HomeView()
}
