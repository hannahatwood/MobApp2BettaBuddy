import SwiftUI

struct TriviaListView: View {
    @StateObject private var viewModel = TriviaViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 1.00, green: 0.93, blue: 0.97),
                        Color(red: 0.96, green: 0.90, blue: 1.00),
                        Color(red: 0.91, green: 0.87, blue: 1.00)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                Group {
                    if viewModel.isLoading {
                        VStack(spacing: 16) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 34))
                                .foregroundStyle(.pink)

                            ProgressView("Loading animal trivia...")
                                .font(.headline)
                                .tint(.pink)
                        }
                    } else if let errorMessage = viewModel.errorMessage {
                        VStack(spacing: 12) {
                            Image(systemName: "exclamationmark.bubble.fill")
                                .font(.system(size: 34))
                                .foregroundStyle(.pink)

                            Text("Oops!")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(Color(red: 0.45, green: 0.22, blue: 0.55))

                            Text(errorMessage)
                                .foregroundStyle(.red)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                    } else {
                        List {
                            Section {
                                VStack(alignment: .leading, spacing: 10) {
                                    HStack {
                                        Text("Betta Buddy")
                                            .font(.largeTitle)
                                            .bold()
                                            .foregroundStyle(
                                                LinearGradient(
                                                    colors: [.pink, .purple],
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                            )

                                        Spacer()

                                        Image(systemName: "sparkles")
                                            .font(.title2)
                                            .foregroundStyle(.pink)
                                    }

                                    Text("An animal trivia quiz inspired by Hannah Atwood's pet betta fish.")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)

                                    Text("Tap a question to choose an answer.")
                                        .font(.footnote)
                                        .foregroundStyle(Color(red: 0.55, green: 0.40, blue: 0.65))
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 22)
                                        .fill(Color.white.opacity(0.70))
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 22)
                                        .stroke(Color.pink.opacity(0.35), lineWidth: 1)
                                )
                                .shadow(color: .pink.opacity(0.15), radius: 8, x: 0, y: 4)
                                .listRowInsets(EdgeInsets())
                                .listRowBackground(Color.clear)
                            }

                            Section {
                                ForEach(viewModel.questions) { question in
                                    NavigationLink(destination: TriviaDetailView(question: question)) {
                                        VStack(alignment: .leading, spacing: 10) {
                                            HStack {
                                                Text("Trivia Question")
                                                    .font(.caption)
                                                    .fontWeight(.semibold)
                                                    .foregroundStyle(Color(red: 0.66, green: 0.33, blue: 0.75))

                                                Spacer()

                                                Text(question.difficulty.capitalized)
                                                    .font(.caption)
                                                    .fontWeight(.semibold)
                                                    .padding(.horizontal, 10)
                                                    .padding(.vertical, 5)
                                                    .background(
                                                        Capsule()
                                                            .fill(Color.pink.opacity(0.18))
                                                    )
                                                    .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))
                                            }

                                            Text(cleanText(question.question))
                                                .font(.headline)
                                                .foregroundStyle(.primary)
                                                .lineLimit(3)

                                            HStack {
                                                Image(systemName: "sparkles")
                                                    .font(.caption)
                                                    .foregroundStyle(.pink)

                                                Text("Tap to play")
                                                    .font(.footnote)
                                                    .foregroundStyle(.secondary)
                                            }
                                        }
                                        .padding()
                                        .background(
                                            RoundedRectangle(cornerRadius: 20)
                                                .fill(Color.white.opacity(0.85))
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(Color.purple.opacity(0.15), lineWidth: 1)
                                        )
                                        .shadow(color: .purple.opacity(0.08), radius: 6, x: 0, y: 4)
                                    }
                                    .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                                    .listRowBackground(Color.clear)
                                }
                            } header: {
                                Text("Animal Trivia Quiz")
                                    .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .background(Color.clear)
                    }
                }
                .padding(.horizontal)
            }
        }
        .task {
            await viewModel.fetchQuestions()
        }
    }

    func cleanText(_ text: String) -> String {
        text
            .replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&#039;", with: "'")
            .replacingOccurrences(of: "&amp;", with: "&")
            .replacingOccurrences(of: "&eacute;", with: "é")
    }
}

#Preview {
    TriviaListView()
}
