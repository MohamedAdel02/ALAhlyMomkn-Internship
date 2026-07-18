//
//  StarRating.swift
//  StarRating
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI

struct StarRating: View {
    @Binding var rating: Int
    var onColor: Color = .yellow
    var offColor: Color = .gray.opacity(0.5)

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: star <= rating ? "star.fill" : "star")
                    .font(.title2)
                    .foregroundStyle(star <= rating ? onColor : offColor)
                    .onTapGesture {
                        withAnimation(.bouncy) {
                            rating = star
                        }
                    }
            }
        }
    }
}

#Preview {
    StarRating(rating: .constant(4))
}
