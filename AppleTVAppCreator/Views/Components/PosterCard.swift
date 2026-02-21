import SwiftUI

struct PosterCard: View {
    let item: MediaItem

    var body: some View {
        Color(white: 0.12)
            .frame(width: 250, height: 375)
            .overlay {
                AsyncImage(url: item.posterURL) { phase in
                    if let image = phase.image {
                        image.resizable().aspectRatio(contentMode: .fill)
                    } else if phase.error != nil {
                        Image(systemName: "film")
                            .font(.largeTitle)
                            .foregroundStyle(.tertiary)
                    } else {
                        ProgressView()
                    }
                }
                .allowsHitTesting(false)
            }
            .clipShape(.rect(cornerRadius: 14))
            .overlay(alignment: .bottomLeading) {
                if item.rating > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundStyle(.yellow)
                        Text(item.ratingText)
                            .font(.callout.bold())
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.black.opacity(0.7), in: Capsule())
                    .padding(10)
                }
            }
    }
}
