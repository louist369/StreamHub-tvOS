import SwiftUI

struct ProviderBadge: View {
    let provider: TMDBProvider

    var body: some View {
        VStack(spacing: 10) {
            Color(white: 0.15)
                .frame(width: 80, height: 80)
                .overlay {
                    AsyncImage(url: provider.logoURL) { phase in
                        if let image = phase.image {
                            image.resizable().aspectRatio(contentMode: .fill)
                        } else {
                            Image(systemName: "play.tv")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .allowsHitTesting(false)
                }
                .clipShape(.rect(cornerRadius: 16))

            Text(provider.providerName)
                .font(.caption)
                .lineLimit(1)
                .frame(width: 90)
                .foregroundStyle(.secondary)
        }
    }
}
