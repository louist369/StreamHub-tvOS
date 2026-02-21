import SwiftUI
import Observation

@Observable
final class AppState {
    var selectedCountry: StreamingCountry {
        didSet {
            UserDefaults.standard.set(selectedCountry.id, forKey: "selectedCountryID")
        }
    }

    init() {
        let savedID = UserDefaults.standard.string(forKey: "selectedCountryID") ?? "US"
        self.selectedCountry = StreamingCountry.allCountries.first { $0.id == savedID } ?? .default
    }
}
