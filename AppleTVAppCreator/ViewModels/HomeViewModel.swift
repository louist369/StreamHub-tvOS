import SwiftUI
import Observation

@Observable
final class HomeViewModel {
    var trendingMovies: [TMDBMovie] = []
    var trendingTV: [TMDBTVShow] = []
    var nowPlayingMovies: [TMDBMovie] = []
    var upcomingMovies: [TMDBMovie] = []
    var topRatedMovies: [TMDBMovie] = []
    var popularTV: [TMDBTVShow] = []
    var topRatedTV: [TMDBTVShow] = []
    var isLoading: Bool = false
    var errorMessage: String?
    private var lastLoadedRegion: String?

    func loadContent(region: String) async {
        guard lastLoadedRegion != region else { return }
        isLoading = true
        errorMessage = nil

        do {
            async let trending = TMDBService.shared.trendingMovies(region: region)
            async let trendTV = TMDBService.shared.trendingTV(region: region)
            async let nowPlaying = TMDBService.shared.nowPlayingMovies(region: region)
            async let upcoming = TMDBService.shared.upcomingMovies(region: region)
            async let topRated = TMDBService.shared.topRatedMovies(region: region)
            async let popTV = TMDBService.shared.popularTV(region: region)
            async let topTV = TMDBService.shared.topRatedTV(region: region)

            let (t, ttv, np, up, tr, ptv, ttopv) = try await (trending, trendTV, nowPlaying, upcoming, topRated, popTV, topTV)

            trendingMovies = t.results
            trendingTV = ttv.results
            nowPlayingMovies = np.results
            upcomingMovies = up.results
            topRatedMovies = tr.results
            popularTV = ptv.results
            topRatedTV = ttopv.results
            lastLoadedRegion = region
        } catch {
            errorMessage = "Failed to load content. Check your API key."
        }

        isLoading = false
    }

    func forceReload(region: String) async {
        lastLoadedRegion = nil
        await loadContent(region: region)
    }
}
