import SwiftUI

struct MediaRow<Content: View>: View {
    let title: String
    let content: () -> Content

    init(_ title: String, @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(title)
                .font(.title2.bold())
                .padding(.horizontal, 60)

            ScrollView(.horizontal) {
                LazyHStack(spacing: 24) {
                    content()
                }
            }
            .contentMargins(.horizontal, 60)
            .scrollIndicators(.hidden)
        }
    }
}
