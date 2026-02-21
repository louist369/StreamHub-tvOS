import SwiftUI

struct HeroCard: View {
    let item: MediaItem

    var body: some View {
        Color(white: 0.08)
            .frame(height: 540)
            .overlay {
                AsyncImage(url: item.backdropURL ?? item.posterURL) { phase in
                    if let image = phase.image {
                        image.resizable().aspectRatio(contentMode: .fill)
                    }
                }
                .allowsHitTesting(false)
            }
            .clipped()
            .overlay(alignment: .bottom) {
                LinearGradient(
                    stops: [
                        .init(color: .clear, location: 0.3),
                        .init(color: .black.opacity(0.8), location: 0.7),
                        .init(color: .black, location: 1.0)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 10) {
                    if item.rating > 0 {
                        HStack(spacing: 6) {
                            Image(systemName: "star.fill")
                                .font(.callout)
                                .foregroundStyle(.yellow)
                            Text(item.ratingText)
                                .font(.headline.bold())
                        }
                    }

                    Text(item.title)
                        .font(.largeTitle.bold())
                        .lineLimit(2)

                    HStack(spacing: 12) {
                        if !item.year.isEmpty {
                            Text(item.year)
                                .font(.title3)
                                .foregroundStyle(.secondary)
                        }
                        Text(item.mediaType == .movie ? "Movie" : "TV Series")
                            .font(.callout)
                            .fontWeight(.medium)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(.ultraThinMaterial, in: Capsule())
                    }
                }
                .padding(.horizontal, 60)
                .padding(.bottom, 40)
            }
            .clipShape(.rect(cornerRadius: 20))
    }
}
