import Foundation

struct StreamingCountry: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let flag: String
    let languageCode: String

    static let allCountries: [StreamingCountry] = [
        StreamingCountry(id: "US", name: "United States", flag: "🇺🇸", languageCode: "en-US"),
        StreamingCountry(id: "GB", name: "United Kingdom", flag: "🇬🇧", languageCode: "en-GB"),
        StreamingCountry(id: "CA", name: "Canada", flag: "🇨🇦", languageCode: "en-CA"),
        StreamingCountry(id: "AU", name: "Australia", flag: "🇦🇺", languageCode: "en-AU"),
        StreamingCountry(id: "DE", name: "Germany", flag: "🇩🇪", languageCode: "de-DE"),
        StreamingCountry(id: "FR", name: "France", flag: "🇫🇷", languageCode: "fr-FR"),
        StreamingCountry(id: "ES", name: "Spain", flag: "🇪🇸", languageCode: "es-ES"),
        StreamingCountry(id: "IT", name: "Italy", flag: "🇮🇹", languageCode: "it-IT"),
        StreamingCountry(id: "JP", name: "Japan", flag: "🇯🇵", languageCode: "ja-JP"),
        StreamingCountry(id: "KR", name: "South Korea", flag: "🇰🇷", languageCode: "ko-KR"),
        StreamingCountry(id: "BR", name: "Brazil", flag: "🇧🇷", languageCode: "pt-BR"),
        StreamingCountry(id: "MX", name: "Mexico", flag: "🇲🇽", languageCode: "es-MX"),
        StreamingCountry(id: "IN", name: "India", flag: "🇮🇳", languageCode: "hi-IN"),
        StreamingCountry(id: "NL", name: "Netherlands", flag: "🇳🇱", languageCode: "nl-NL"),
        StreamingCountry(id: "SE", name: "Sweden", flag: "🇸🇪", languageCode: "sv-SE"),
        StreamingCountry(id: "NO", name: "Norway", flag: "🇳🇴", languageCode: "no-NO"),
        StreamingCountry(id: "DK", name: "Denmark", flag: "🇩🇰", languageCode: "da-DK"),
        StreamingCountry(id: "FI", name: "Finland", flag: "🇫🇮", languageCode: "fi-FI"),
        StreamingCountry(id: "PT", name: "Portugal", flag: "🇵🇹", languageCode: "pt-PT"),
        StreamingCountry(id: "IE", name: "Ireland", flag: "🇮🇪", languageCode: "en-IE"),
        StreamingCountry(id: "NZ", name: "New Zealand", flag: "🇳🇿", languageCode: "en-NZ"),
        StreamingCountry(id: "ZA", name: "South Africa", flag: "🇿🇦", languageCode: "en-ZA"),
        StreamingCountry(id: "PL", name: "Poland", flag: "🇵🇱", languageCode: "pl-PL"),
        StreamingCountry(id: "AT", name: "Austria", flag: "🇦🇹", languageCode: "de-AT"),
        StreamingCountry(id: "CH", name: "Switzerland", flag: "🇨🇭", languageCode: "de-CH"),
        StreamingCountry(id: "BE", name: "Belgium", flag: "🇧🇪", languageCode: "fr-BE"),
        StreamingCountry(id: "AR", name: "Argentina", flag: "🇦🇷", languageCode: "es-AR"),
        StreamingCountry(id: "CL", name: "Chile", flag: "🇨🇱", languageCode: "es-CL"),
        StreamingCountry(id: "CO", name: "Colombia", flag: "🇨🇴", languageCode: "es-CO"),
        StreamingCountry(id: "TH", name: "Thailand", flag: "🇹🇭", languageCode: "th-TH"),
        StreamingCountry(id: "SG", name: "Singapore", flag: "🇸🇬", languageCode: "en-SG"),
        StreamingCountry(id: "PH", name: "Philippines", flag: "🇵🇭", languageCode: "en-PH"),
        StreamingCountry(id: "TR", name: "Turkey", flag: "🇹🇷", languageCode: "tr-TR"),
    ]

    static let `default` = allCountries.first { $0.id == "US" }!
}
