//
//  ContentView.swift
//  CustomModifier
//
//  Created by Mohamed Adel on 15/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedMovie: Movie?

    var body: some View {
        NavigationStack {
            List(Movie.all, id: \.name) { movie in
                Text(movie.name)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedMovie = movie
                    }
            }
            .navigationDestination(item: $selectedMovie) { movie in
                MovieDetailView(movie: movie)
            }
        }
    }
}

#Preview {
    ContentView()
}
