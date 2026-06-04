import Foundation
import Combine

@MainActor
class TriviaViewModel: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    func fetchQuestions() async {
        isLoading = true
        errorMessage = nil

        guard let url = URL(string: "https://opentdb.com/api.php?amount=20&category=27&type=multiple") else {
            errorMessage = "Invalid URL."
            isLoading = false
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedResponse = try JSONDecoder().decode(TriviaResponse.self, from: data)

            questions = decodedResponse.results

            if questions.isEmpty {
                errorMessage = "No trivia questions were found."
            }
        } catch {
            print("Error loading questions: \(error.localizedDescription)")
            errorMessage = "Could not load trivia questions. Check your internet connection and try again."
        }

        isLoading = false
    }
}
