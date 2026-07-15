//
//  MovieDetailPopup.swift
//  CustomModifier
//
//  Created by Mohamed Adel on 14/07/2026.
//

import SwiftUI

struct MovieDetailPopup: View {
    let movie: Movie

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(movie.name)
                .font(.title2.bold())

            Divider()

            Label(movie.director, systemImage: "video.fill")
            Label("\(String(movie.year))", systemImage: "calendar")
            Label("\(movie.rating, specifier: "%.1f")", systemImage: "star.fill")
        }
        .padding(20)
        .frame(maxWidth: 300)
    }
}

#Preview {
    MovieDetailPopup(movie: Movie.birdman)
}
