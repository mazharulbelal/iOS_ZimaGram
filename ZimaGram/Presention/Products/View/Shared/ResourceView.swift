import SwiftUI
struct ErrorView: View {
  let message: String
  let retryAction: () -> Void
  var body: some View {
    VStack(spacing: 12) {
      Text(message)
        .foregroundColor(.red.opacity(0.8))
        .multilineTextAlignment(.center)
        .padding(.horizontal)
      Button("Retry", action: retryAction)
        .padding(.horizontal)
        .buttonStyle(.bordered)
    }
    .padding()
  }
}

struct LoadingRow: View {
  var body: some View {
    HStack {
      Spacer()
      ProgressView()
      Spacer()
    }
    .padding(.vertical, 8)
  }
}
