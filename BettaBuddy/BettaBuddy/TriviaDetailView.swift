import SwiftUI

struct TriviaDetailView: View {
    let question: TriviaQuestion

    @State private var answerChoices: [String] = []
    @State private var selectedAnswer: String?

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 1.00, green: 0.94, blue: 0.97),
                    Color(red: 0.96, green: 0.91, blue: 1.00),
                    Color(red: 0.92, green: 0.88, blue: 1.00)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Question")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))

                            Spacer()

                            Image(systemName: "sparkles")
                                .foregroundStyle(.pink)
                        }

                        Text(cleanText(question.question))
                            .font(.title2)
                            .bold()
                            .foregroundStyle(Color(red: 0.35, green: 0.18, blue: 0.45))
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white.opacity(0.80))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(Color.pink.opacity(0.25), lineWidth: 1)
                    )
                    .shadow(color: .pink.opacity(0.12), radius: 8, x: 0, y: 4)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Choose Your Answer")
                            .font(.headline)
                            .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))

                        ForEach(answerChoices, id: \.self) { answer in
                            Button {
                                selectedAnswer = answer
                            } label: {
                                HStack {
                                    Text(answer)
                                        .multilineTextAlignment(.leading)
                                        .foregroundStyle(.primary)

                                    Spacer()

                                    if selectedAnswer == answer {
                                        Image(systemName:
                                            selectedAnswer == cleanText(question.correctAnswer)
                                            ? "checkmark.circle.fill"
                                            : "xmark.circle.fill"
                                        )
                                        .foregroundStyle(
                                            selectedAnswer == cleanText(question.correctAnswer)
                                            ? .green
                                            : .red
                                        )
                                    }
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(
                                            selectedAnswer == answer
                                            ? Color.pink.opacity(0.20)
                                            : Color.white.opacity(0.78)
                                        )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(Color.purple.opacity(0.18), lineWidth: 1)
                                )
                                .shadow(color: .purple.opacity(0.06), radius: 5, x: 0, y: 3)
                            }
                            .buttonStyle(.plain)
                            .disabled(selectedAnswer != nil)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white.opacity(0.60))
                    )

                    if let selectedAnswer = selectedAnswer {
                        VStack(alignment: .leading, spacing: 10) {
                            if selectedAnswer == cleanText(question.correctAnswer) {
                                Text("Correct! 🎉")
                                    .font(.title3)
                                    .bold()
                                    .foregroundStyle(.green)

                                Text("Nice job! You picked the right answer.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            } else {
                                Text("Not quite")
                                    .font(.title3)
                                    .bold()
                                    .foregroundStyle(.red)

                                Text("The correct answer is: \(cleanText(question.correctAnswer))")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 22)
                                .fill(Color.white.opacity(0.80))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color.pink.opacity(0.22), lineWidth: 1)
                        )
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Question Details")
                            .font(.headline)
                            .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))

                        InfoSection(title: "Category", value: question.category)
                        InfoSection(title: "Difficulty", value: question.difficulty.capitalized)
                        InfoSection(title: "Question Type", value: question.type.capitalized)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white.opacity(0.78))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(Color.purple.opacity(0.18), lineWidth: 1)
                    )

                    VStack(alignment: .leading, spacing: 6) {
                        Text("About Betta Buddy")
                            .font(.headline)
                            .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))

                        Text("This app uses a public API to show animal trivia questions in a SwiftUI quiz app.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.white.opacity(0.75))
                    )
                }
                .padding()
            }
        }
        .navigationTitle("Trivia Quiz")
        .onAppear {
            if answerChoices.isEmpty {
                answerChoices = (question.incorrectAnswers + [question.correctAnswer])
                    .map { cleanText($0) }
                    .shuffled()
            }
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

struct InfoSection: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.caption)
                .foregroundStyle(Color(red: 0.60, green: 0.28, blue: 0.70))

            Text(value)
                .font(.body)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    TriviaDetailView(
        question: TriviaQuestion(
            category: "Animals",
            type: "multiple",
            difficulty: "easy",
            question: "What animal is known as man's best friend?",
            correctAnswer: "Dog",
            incorrectAnswers: ["Cat", "Fish", "Bird"]
        )
    )
}
