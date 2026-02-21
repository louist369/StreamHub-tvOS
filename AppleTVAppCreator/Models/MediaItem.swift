import Foundation

enum MediaType: String, Sendable, Hashable {
    case movie
    case tv
}

struct MediaItem: Identifiable, Hashable, Sendable {
    let id: Int
    let mediaType: MediaType
    let title: String
    let overview: String
    let posterURL: URL?
    let backdropURL: URL?
    let year: String
    let rating: Double

    var ratingText: String {
        String(format: "%.1f", rating)
    }

    static func fromMovie(_ movie: TMDBMovie) -> MediaItem {
        MediaItem(
            id: movie.id,
            mediaType: .movie,
            title: movie.title,
            overview: movie.overview,
            posterURL: movie.posterURL,
            backdropURL: movie.backdropURL,
            year: movie.year,
            rating: movie.voteAverage
        )
    }

    static func fromTVShow(_ show: TMDBTVShow) -> MediaItem {
        MediaItem(
            id: show.id,
            mediaType: .tv,
            title: show.name,
            overview: show.overview,
            posterURL: show.posterURL,
            backdropURL: show.backdropURL,
            year: show.year,
            rating: show.voteAverage
        )
    }

    static func fromSearchResult(_ result: TMDBSearchResult) -> MediaItem? {
        guard result.isMovie || result.isTVShow else { return nil }
        return MediaItem(
            id: result.id,
            mediaType: result.isMovie ? .movie : .tv,
            title: result.displayTitle,
            overview: result.overview ?? "",
            posterURL: result.posterURL,
            backdropURL: nil,
            year: result.year,
            rating: result.voteAverage ?? 0
        )
    }
}
