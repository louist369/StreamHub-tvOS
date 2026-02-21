import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) private var appState
    @State private var searchText: String = ""

    private var filteredCountries: [StreamingCountry] {
        if searchText.isEmpty {
            return StreamingCountry.allCountries
        }
        return StreamingCountry.allCountries.filter {
            $0.name.localizedStandardContains(searchText) ||
            $0.id.localizedStandardContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 20) {
                        Text(appState.selectedCountry.flag)
                            .font(.system(size: 48))
                        VStack(alignment: .leading, spacing: 4) {
                            Text(appState.selectedCountry.name)
                                .font(.title3.bold())
                            Text("Region code: \(appState.selectedCountry.id)")
                                .font(.callout)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text("Current Region")
                } footer: {
                    Text("Streaming availability varies by region. Change your region to see what's available in different countries.")
                }

                Section("Select Region") {
                    ForEach(filteredCountries) { country in
                        Button {
                            appState.selectedCountry = country
                        } label: {
                            HStack(spacing: 16) {
                                Text(country.flag)
                                    .font(.title2)
                                Text(country.name)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if country.id == appState.selectedCountry.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.green)
                                        .font(.title3)
                                }
                            }
                        }
                    }
                }

                Section {
                    HStack {
                        Image(systemName: "info.circle")
                            .foregroundStyle(.secondary)
                        Text("Streaming data powered by TMDB & JustWatch")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Region")
            .searchable(text: $searchText, prompt: "Search countries...")
        }
    }
}
