//
//  ContentView.swift
//  CustomModifier
//
//  Created by Mohamed Adel on 14/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedMovie: Movie?
    @State private var showPopup = false

    var body: some View {
        List(Movie.all, id: \.name) { movie in
            Text(movie.name)
                .contentShape(Rectangle())
                .onTapGesture {
                    selectedMovie = movie
                    showPopup = true
                }
        }
        .popup(isPresented: $showPopup) {
            if let movie = selectedMovie {
                MovieDetailPopup(movie: movie)
            }
        }
    }
}

#Preview {
    ContentView()
}
