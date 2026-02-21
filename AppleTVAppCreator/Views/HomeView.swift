import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 48) {
                    if let featured = viewModel.trendingMovies.first {
                        NavigationLink(value: MediaItem.fromMovie(featured)) {
                            HeroCard(item: .fromMovie(featured))
                        }
                        .buttonStyle(.plain)
                    }

                    if !viewModel.trendingMovies.isEmpty {
                        MediaRow("Trending Movies") {
                            ForEach(viewModel.trendingMovies) { movie in
                                let item = MediaItem.fromMovie(movie)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.trendingTV.isEmpty {
                        MediaRow("Trending TV Shows") {
                            ForEach(viewModel.trendingTV) { show in
                                let item = MediaItem.fromTVShow(show)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.nowPlayingMovies.isEmpty {
                        MediaRow("Now Playing") {
                            ForEach(viewModel.nowPlayingMovies) { movie in
                                let item = MediaItem.fromMovie(movie)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.popularTV.isEmpty {
                        MediaRow("Popular TV") {
                            ForEach(viewModel.popularTV) { show in
                                let item = MediaItem.fromTVShow(show)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.upcomingMovies.isEmpty {
                        MediaRow("Coming Soon") {
                            ForEach(viewModel.upcomingMovies) { movie in
                                let item = MediaItem.fromMovie(movie)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.topRatedMovies.isEmpty {
                        MediaRow("Top Rated Movies") {
                            ForEach(viewModel.topRatedMovies) { movie in
                                let item = MediaItem.fromMovie(movie)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !viewModel.topRatedTV.isEmpty {
                        MediaRow("Top Rated TV") {
                            ForEach(viewModel.topRatedTV) { show in
                                let item = MediaItem.fromTVShow(show)
                                NavigationLink(value: item) {
                                    PosterCard(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.bottom, 60)
            }
            .navigationTitle("StreamHub")
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    HStack(spacing: 8) {
                        Text(appState.selectedCountry.flag)
                        Text(appState.selectedCountry.id)
                            .font(.callout.bold())
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationDestination(for: MediaItem.self) { item in
                DetailView(item: item)
            }
            .overlay {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.black.opacity(0.7))
                }
            }
            .overlay {
                if let error = viewModel.errorMessage, !viewModel.isLoading {
                    ContentUnavailableView {
                        Label("Error", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(error)
                    } actions: {
                        Button("Retry") {
                            Task {
                                await viewModel.forceReload(region: appState.selectedCountry.id)
                            }
                        }
                    }
                }
            }
            .task(id: appState.selectedCountry.id) {
                await viewModel.forceReload(region: appState.selectedCountry.id)
            }
        }
    }
}
