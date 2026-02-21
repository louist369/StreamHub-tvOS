import SwiftUI
import Observation

@Observable
final class SearchViewModel {
    var query: String = ""
    var results: [MediaItem] = []
    var isSearching: Bool = false
    private var searchTask: Task<Void, Never>?

    func search() {
        searchTask?.cancel()
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            results = []
            return
        }

        isSearching = true
        searchTask = Task {
            try? await Task.sleep(for: .milliseconds(400))
            guard !Task.isCancelled else { return }

            do {
                let response = try await TMDBService.shared.multiSearch(query: trimmed)
                guard !Task.isCancelled else { return }
                results = response.results.compactMap { MediaItem.fromSearchResult($0) }
            } catch {
                guard !Task.isCancelled else { return }
                results = []
            }
            isSearching = false
        }
    }
}
