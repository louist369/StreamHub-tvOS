import SwiftUI

struct DetailView: View {
    let item: MediaItem
    @Environment(AppState.self) private var appState
    @State private var viewModel = DetailViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Color(white: 0.08)
                    .frame(height: 600)
                    .overlay {
                        AsyncImage(url: viewModel.backdropURL ?? item.backdropURL ?? item.posterURL) { phase in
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
                        VStack(alignment: .leading, spacing: 12) {
                            if !viewModel.displayTagline.isEmpty {
                                Text(viewModel.displayTagline)
                                    .font(.headline)
                                    .foregroundStyle(.secondary)
                                    .italic()
                            }

                            Text(viewModel.displayTitle.isEmpty ? item.title : viewModel.displayTitle)
                                .font(.largeTitle.bold())

                            HStack(spacing: 16) {
                                if !viewModel.displayMeta.isEmpty {
                                    Text(viewModel.displayMeta)
                                        .font(.title3)
                                        .foregroundStyle(.secondary)
                                }

                                if !viewModel.displayRating.isEmpty {
                                    HStack(spacing: 6) {
                                        Image(systemName: "star.fill")
                                            .font(.body)
                                            .foregroundStyle(.yellow)
                                        Text(viewModel.displayRating)
                                            .font(.title3.bold())
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 80)
                        .padding(.bottom, 40)
                    }

                VStack(alignment: .leading, spacing: 32) {
                    if !viewModel.displayGenres.isEmpty {
                        ScrollView(.horizontal) {
                            HStack(spacing: 12) {
                                ForEach(viewModel.displayGenres) { genre in
                                    Text(genre.name)
                                        .font(.callout)
                                        .fontWeight(.medium)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(.white.opacity(0.1), in: Capsule())
                                }
                            }
                        }
                        .scrollIndicators(.hidden)
                    }

                    if let trailer = viewModel.trailer, let url = trailer.youtubeURL {
                        Link(destination: url) {
                            HStack(spacing: 10) {
                                Image(systemName: "play.fill")
                                Text("Watch Trailer")
                                    .fontWeight(.semibold)
                            }
                            .font(.title3)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 16)
                            .background(.red)
                            .foregroundStyle(.white)
                            .clipShape(.rect(cornerRadius: 12))
                        }
                    }

                    if !viewModel.displayOverview.isEmpty {
                        Text(viewModel.displayOverview)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .lineSpacing(6)
                            .frame(maxWidth: 900, alignment: .leading)
                    }

                    streamingProvidersSection

                    if viewModel.videos.count > 1 {
                        videosSection
                    }
                }
                .padding(.horizontal, 80)
                .padding(.top, 20)
                .padding(.bottom, 60)
            }
        }
        .task {
            await viewModel.loadDetail(
                id: item.id,
                mediaType: item.mediaType,
                region: appState.selectedCountry.id
            )
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.black.opacity(0.5))
            }
        }
    }

    @ViewBuilder
    private var streamingProvidersSection: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack {
                Text("Where to Watch")
                    .font(.title2.bold())
                Spacer()
                Text(appState.selectedCountry.flag + " " + appState.selectedCountry.name)
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }

            if let providers = viewModel.providers {
                if let flatrate = providers.flatrate, !flatrate.isEmpty {
                    VStack(alignment: .leading, spacing: 14) {
                        Label("Stream", systemImage: "play.circle.fill")
                            .font(.headline)
                            .foregroundStyle(.green)

                        ScrollView(.horizontal) {
                            HStack(spacing: 20) {
                                ForEach(flatrate) { provider in
                                    ProviderBadge(provider: provider)
                                }
                            }
                        }
                        .scrollIndicators(.hidden)
                    }
                }

                if let rent = providers.rent, !rent.isEmpty {
                    VStack(alignment: .leading, spacing: 14) {
                        Label("Rent", systemImage: "cart.fill")
                            .font(.headline)
                            .foregroundStyle(.orange)

                        ScrollView(.horizontal) {
                            HStack(spacing: 20) {
                                ForEach(rent) { provider in
                                    ProviderBadge(provider: provider)
                                }
                            }
                        }
                        .scrollIndicators(.hidden)
                    }
                }

                if let buy = providers.buy, !buy.isEmpty {
                    VStack(alignment: .leading, spacing: 14) {
                        Label("Buy", systemImage: "bag.fill")
                            .font(.headline)
                            .foregroundStyle(.blue)

                        ScrollView(.horizontal) {
                            HStack(spacing: 20) {
                                ForEach(buy) { provider in
                                    ProviderBadge(provider: provider)
                                }
                            }
                        }
                        .scrollIndicators(.hidden)
                    }
                }

                if providers.flatrate == nil && providers.rent == nil && providers.buy == nil {
                    noProvidersView
                }
            } else if !viewModel.isLoading {
                noProvidersView
            }

            Text("Streaming data by JustWatch")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(.top, 8)
    }

    private var noProvidersView: some View {
        HStack(spacing: 12) {
            Image(systemName: "exclamationmark.circle")
                .foregroundStyle(.secondary)
            Text("Not available to stream in \(appState.selectedCountry.name)")
                .font(.callout)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color.white.opacity(0.05), in: .rect(cornerRadius: 16))
    }

    @ViewBuilder
    private var videosSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Videos")
                .font(.title2.bold())

            ScrollView(.horizontal) {
                HStack(spacing: 20) {
                    ForEach(viewModel.videos) { video in
                        if let url = video.youtubeURL {
                            Link(destination: url) {
                                VStack(alignment: .leading, spacing: 10) {
                                    Color(white: 0.15)
                                        .frame(width: 400, height: 225)
                                        .overlay {
                                            AsyncImage(url: video.thumbnailURL) { phase in
                                                if let image = phase.image {
                                                    image.resizable().aspectRatio(contentMode: .fill)
                                                }
                                            }
                                            .allowsHitTesting(false)
                                        }
                                        .clipShape(.rect(cornerRadius: 12))
                                        .overlay {
                                            Image(systemName: "play.circle.fill")
                                                .font(.system(size: 50))
                                                .foregroundStyle(.white)
                                                .shadow(radius: 8)
                                        }

                                    Text(video.name)
                                        .font(.callout)
                                        .lineLimit(2)
                                        .foregroundStyle(.primary)
                                        .frame(width: 400, alignment: .leading)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
        .padding(.top, 8)
    }
}
