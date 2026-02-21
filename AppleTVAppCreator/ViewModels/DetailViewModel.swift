import SwiftUI
import Observation

@Observable
final class DetailViewModel {
    var movieDetail: TMDBMovieDetail?
    var tvDetail: TMDBTVDetail?
    var providers: TMDBCountryProviders?
    var videos: [TMDBVideo] = []
    var isLoading: Bool = false
    var errorMessage: String?

    func loadDetail(id: Int, mediaType: MediaType, region: String) async {
        isLoading = true
        errorMessage = nil

        do {
            switch mediaType {
            case .movie:
                async let detail = TMDBService.shared.movieDetail(id: id)
                async let watchProviders = TMDBService.shared.movieWatchProviders(id: id)
                async let vids = TMDBService.shared.movieVideos(id: id)

                let (d, wp, v) = try await (detail, watchProviders, vids)
                movieDetail = d
                providers = wp.results[region]
                videos = v.results.filter { $0.site == "YouTube" }

            case .tv:
                async let detail = TMDBService.shared.tvDetail(id: id)
                async let watchProviders = TMDBService.shared.tvWatchProviders(id: id)
                async let vids = TMDBService.shared.tvVideos(id: id)

                let (d, wp, v) = try await (detail, watchProviders, vids)
                tvDetail = d
                providers = wp.results[region]
                videos = v.results.filter { $0.site == "YouTube" }
            }
        } catch {
            errorMessage = "Failed to load details."
        }

        isLoading = false
    }

    var displayTitle: String {
        movieDetail?.title ?? tvDetail?.name ?? ""
    }

    var displayOverview: String {
        movieDetail?.overview ?? tvDetail?.overview ?? ""
    }

    var displayTagline: String {
        movieDetail?.tagline ?? tvDetail?.tagline ?? ""
    }

    var displayYear: String {
        movieDetail?.year ?? tvDetail?.year ?? ""
    }

    var displayRating: String {
        if let m = movieDetail {
            return String(format: "%.1f", m.voteAverage)
        }
        if let t = tvDetail {
            return String(format: "%.1f", t.voteAverage)
        }
        return ""
    }

    var displayMeta: String {
        if let m = movieDetail {
            return [m.year, m.runtimeText].filter { !$0.isEmpty }.joined(separator: " · ")
        }
        if let t = tvDetail {
            return [t.year, t.seasonsText].filter { !$0.isEmpty }.joined(separator: " · ")
        }
        return ""
    }

    var displayGenres: [TMDBGenre] {
        movieDetail?.genres ?? tvDetail?.genres ?? []
    }

    var backdropURL: URL? {
        movieDetail?.backdropURL ?? tvDetail?.backdropURL
    }

    var trailer: TMDBVideo? {
        videos.first { $0.type == "Trailer" } ?? videos.first
    }
}
