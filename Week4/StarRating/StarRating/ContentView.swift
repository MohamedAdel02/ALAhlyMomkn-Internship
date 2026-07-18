//
//  ContentView.swift
//  StarRating
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var movieRating = 3

    var body: some View {
        VStack(spacing: 16) {
            Text("Rate this movie")
                .font(.headline)

            StarRating(rating: $movieRating)
                

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
