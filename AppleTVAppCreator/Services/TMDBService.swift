import Foundation

enum TMDBError: Error, Sendable {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case noAPIKey
}

final class TMDBService: Sendable {
    static let shared = TMDBService()
    private let baseURL = "https://api.themoviedb.org/3"
    private let session = URLSession.shared
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        return d
    }()

    private let accessToken: String = Config.EXPO_PUBLIC_TMDB_ACCESS_TOKEN

    private func buildURL(_ path: String, queryItems: [URLQueryItem] = []) -> URL? {
        var components = URLComponents(string: baseURL + path)
        components?.queryItems = queryItems.isEmpty ? nil : queryItems
        return components?.url
    }

    private func fetch<T: Decodable & Sendable>(_ path: String, queryItems: [URLQueryItem] = []) async throws -> T {
        guard !accessToken.isEmpty else { throw TMDBError.noAPIKey }
        guard let url = buildURL(path, queryItems: queryItems) else { throw TMDBError.invalidURL }

        do {
            var request = URLRequest(url: url)
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            request.setValue("application/json", forHTTPHeaderField: "accept")
            let (data, _) = try await session.data(for: request)
            return try decoder.decode(T.self, from: data)
        } catch let error as DecodingError {
            throw TMDBError.decodingError(error)
        } catch {
            throw TMDBError.networkError(error)
        }
    }

    func trendingMovies(region: String, page: Int = 1) async throws -> TMDBMovieResponse {
        try await fetch("/trending/movie/week", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func trendingTV(region: String, page: Int = 1) async throws -> TMDBTVResponse {
        try await fetch("/trending/tv/week", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func popularMovies(region: String, page: Int = 1) async throws -> TMDBMovieResponse {
        try await fetch("/movie/popular", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func topRatedMovies(region: String, page: Int = 1) async throws -> TMDBMovieResponse {
        try await fetch("/movie/top_rated", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func upcomingMovies(region: String, page: Int = 1) async throws -> TMDBMovieResponse {
        try await fetch("/movie/upcoming", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func nowPlayingMovies(region: String, page: Int = 1) async throws -> TMDBMovieResponse {
        try await fetch("/movie/now_playing", queryItems: [
            URLQueryItem(name: "region", value: region),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func popularTV(region: String, page: Int = 1) async throws -> TMDBTVResponse {
        try await fetch("/tv/popular", queryItems: [
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func topRatedTV(region: String, page: Int = 1) async throws -> TMDBTVResponse {
        try await fetch("/tv/top_rated", queryItems: [
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func airingTodayTV(region: String, page: Int = 1) async throws -> TMDBTVResponse {
        try await fetch("/tv/airing_today", queryItems: [
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func movieDetail(id: Int) async throws -> TMDBMovieDetail {
        try await fetch("/movie/\(id)")
    }

    func tvDetail(id: Int) async throws -> TMDBTVDetail {
        try await fetch("/tv/\(id)")
    }

    func movieWatchProviders(id: Int) async throws -> TMDBWatchProvidersResponse {
        try await fetch("/movie/\(id)/watch/providers")
    }

    func tvWatchProviders(id: Int) async throws -> TMDBWatchProvidersResponse {
        try await fetch("/tv/\(id)/watch/providers")
    }

    func movieVideos(id: Int) async throws -> TMDBVideoResponse {
        try await fetch("/movie/\(id)/videos")
    }

    func tvVideos(id: Int) async throws -> TMDBVideoResponse {
        try await fetch("/tv/\(id)/videos")
    }

    func multiSearch(query: String, page: Int = 1) async throws -> TMDBMultiSearchResponse {
        try await fetch("/search/multi", queryItems: [
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "page", value: "\(page)")
        ])
    }

    func discoverMovies(region: String, withProvider: Int? = nil, page: Int = 1) async throws -> TMDBMovieResponse {
        var items = [
            URLQueryItem(name: "watch_region", value: region),
            URLQueryItem(name: "sort_by", value: "popularity.desc"),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        if let withProvider {
            items.append(URLQueryItem(name: "with_watch_providers", value: "\(withProvider)"))
            items.append(URLQueryItem(name: "with_watch_monetization_types", value: "flatrate"))
        }
        return try await fetch("/discover/movie", queryItems: items)
    }

    func discoverTV(region: String, withProvider: Int? = nil, page: Int = 1) async throws -> TMDBTVResponse {
        var items = [
            URLQueryItem(name: "watch_region", value: region),
            URLQueryItem(name: "sort_by", value: "popularity.desc"),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        if let withProvider {
            items.append(URLQueryItem(name: "with_watch_providers", value: "\(withProvider)"))
            items.append(URLQueryItem(name: "with_watch_monetization_types", value: "flatrate"))
        }
        return try await fetch("/discover/tv", queryItems: items)
    }
}
