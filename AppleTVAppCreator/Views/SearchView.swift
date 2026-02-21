import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()

    var body: some View {
        NavigationStack {
            List {
                if viewModel.results.isEmpty && !viewModel.query.isEmpty && !viewModel.isSearching {
                    ContentUnavailableView.search(text: viewModel.query)
                } else {
                    ForEach(viewModel.results) { item in
                        NavigationLink(value: item) {
                            SearchResultRow(item: item)
                        }
                    }
                }
            }
            .navigationTitle("Search")
            .searchable(text: $viewModel.query, prompt: "Movies, TV Shows...")
            .onChange(of: viewModel.query) { _, _ in
                viewModel.search()
            }
            .overlay {
                if viewModel.query.isEmpty && viewModel.results.isEmpty {
                    ContentUnavailableView(
                        "Find Movies & TV Shows",
                        systemImage: "magnifyingglass",
                        description: Text("Search across all streaming services")
                    )
                }
            }
            .navigationDestination(for: MediaItem.self) { item in
                DetailView(item: item)
            }
        }
    }
}

struct SearchResultRow: View {
    let item: MediaItem

    var body: some View {
        HStack(spacing: 20) {
            Color(white: 0.15)
                .frame(width: 120, height: 180)
                .overlay {
                    AsyncImage(url: item.posterURL) { phase in
                        if let image = phase.image {
                            image.resizable().aspectRatio(contentMode: .fill)
                        } else {
                            Image(systemName: "film")
                                .font(.title)
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .allowsHitTesting(false)
                }
                .clipShape(.rect(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 8) {
                Text(item.title)
                    .font(.title3)
                    .lineLimit(2)

                HStack(spacing: 10) {
                    Text(item.mediaType == .movie ? "Movie" : "TV")
                        .font(.callout)
                        .fontWeight(.medium)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(.white.opacity(0.1), in: Capsule())

                    if !item.year.isEmpty {
                        Text(item.year)
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }

                    if item.rating > 0 {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.caption)
                                .foregroundStyle(.yellow)
                            Text(item.ratingText)
                                .font(.callout)
                        }
                    }
                }
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
