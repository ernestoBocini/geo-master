//
//  QuizView.swift
//  geo-master
//

import SwiftUI

// MARK: - Quiz View

struct QuizView: View {
    let continent: Continent
    let mode: QuizMode
    @ObservedObject var streakManager: StreakManager

    @State private var questions: [QuizQuestion] = []
    @State private var currentIndex = 0
    @State private var score = 0
    @State private var selectedAnswer: String? = nil
    @State private var isComplete = false

    @Environment(\.dismiss) private var dismiss

    private var currentQuestion: QuizQuestion? {
        guard !questions.isEmpty, currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            if isComplete {
                ResultView(
                    score: score,
                    total: questions.count,
                    continent: continent,
                    onPlayAgain: resetQuiz,
                    onBack: { dismiss() }
                )
            } else if let question = currentQuestion {
                QuizQuestionView(
                    question: question,
                    questionNumber: currentIndex + 1,
                    totalQuestions: questions.count,
                    score: score,
                    mode: mode,
                    continent: continent,
                    selectedAnswer: selectedAnswer,
                    onSelect: handleAnswer
                )
            } else {
                ProgressView()
            }
        }
        .navigationTitle(isComplete ? "Results" : mode.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(isComplete)
        .onAppear(perform: buildQuestions)
        // Auto-advance 1.1s after an answer is selected
        .task(id: selectedAnswer) {
            guard selectedAnswer != nil else { return }
            try? await Task.sleep(nanoseconds: 1_100_000_000)
            advanceQuestion()
        }
    }

    // MARK: - Logic

    private func handleAnswer(_ answer: String) {
        guard selectedAnswer == nil else { return }
        selectedAnswer = answer
        if answer == currentQuestion?.correctAnswer { score += 1 }
    }

    private func advanceQuestion() {
        if currentIndex + 1 >= questions.count {
            isComplete = true
            streakManager.recordCompletion(for: continent)
        } else {
            currentIndex += 1
            selectedAnswer = nil
        }
    }

    private func resetQuiz() {
        currentIndex = 0
        score = 0
        selectedAnswer = nil
        isComplete = false
        buildQuestions()
    }

    private func buildQuestions() {
        let pool = CountryData.countries(for: continent)
        let questionCountries = Array(pool.shuffled().prefix(10))

        questions = questionCountries.map { country in
            let correct: String
            let wrongs: [String]

            switch mode {
            case .flag:
                correct = country.flag
                wrongs = CountryData.all
                    .filter { $0.id != country.id }
                    .shuffled()
                    .prefix(3)
                    .map { $0.flag }
            case .capital:
                correct = country.capital
                wrongs = CountryData.all
                    .filter { $0.id != country.id && $0.capital != country.capital }
                    .shuffled()
                    .prefix(3)
                    .map { $0.capital }
            }

            return QuizQuestion(
                country: country,
                options: ([correct] + wrongs).shuffled(),
                correctAnswer: correct
            )
        }
    }
}

// MARK: - Question View

struct QuizQuestionView: View {
    let question: QuizQuestion
    let questionNumber: Int
    let totalQuestions: Int
    let score: Int
    let mode: QuizMode
    let continent: Continent
    let selectedAnswer: String?
    let onSelect: (String) -> Void

    private var isAnswered: Bool { selectedAnswer != nil }

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            VStack(spacing: 10) {
                HStack {
                    Text("Question \(questionNumber) of \(totalQuestions)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("Score: \(score)")
                        .font(.caption.bold())
                        .foregroundStyle(continent.color)
                }
                ProgressView(value: Double(questionNumber - 1), total: Double(totalQuestions))
                    .tint(continent.color)
            }
            .padding(.horizontal)
            .padding(.top, 8)

            Spacer()

            // Country name prompt
            VStack(spacing: 8) {
                Text(mode == .flag ? "Which flag belongs to" : "What is the capital of")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(question.country.name)
                    .font(.system(size: 28, weight: .bold))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()

            // Answer options
            if mode == .flag {
                flagGrid
            } else {
                capitalList
            }

            Spacer(minLength: 40)
        }
    }

    // MARK: Flag grid (2 × 2)

    private var flagGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
            ForEach(question.options, id: \.self) { option in
                Button { onSelect(option) } label: {
                    ZStack(alignment: .bottomTrailing) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(optionBackground(option))
                            .shadow(color: .black.opacity(0.08), radius: 5, y: 3)

                        Text(option)
                            .font(.system(size: 62))
                            .padding(14)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)

                        if isAnswered {
                            feedbackIcon(option)
                                .padding(8)
                        }
                    }
                    .aspectRatio(1.1, contentMode: .fit)
                }
                .disabled(isAnswered)
                .scaleEffect(selectedAnswer == option ? 0.95 : 1.0)
                .animation(.spring(duration: 0.2), value: selectedAnswer)
            }
        }
        .padding(.horizontal)
    }

    // MARK: Capital list

    private var capitalList: some View {
        VStack(spacing: 10) {
            ForEach(question.options, id: \.self) { option in
                Button { onSelect(option) } label: {
                    HStack(spacing: 12) {
                        Text(option)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(capitalTextColor(option))
                            .multilineTextAlignment(.leading)
                        Spacer()
                        if isAnswered { feedbackIcon(option) }
                    }
                    .padding(16)
                    .background(optionBackground(option))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(isAnswered)
                .scaleEffect(selectedAnswer == option ? 0.97 : 1.0)
                .animation(.spring(duration: 0.2), value: selectedAnswer)
            }
        }
        .padding(.horizontal)
    }

    // MARK: Helpers

    @ViewBuilder
    private func feedbackIcon(_ option: String) -> some View {
        if option == question.correctAnswer {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
                .font(.title3)
        } else if option == selectedAnswer {
            Image(systemName: "xmark.circle.fill")
                .foregroundStyle(.red)
                .font(.title3)
        }
    }

    private func optionBackground(_ option: String) -> Color {
        guard isAnswered else { return Color(.secondarySystemGroupedBackground) }
        if option == question.correctAnswer { return .green.opacity(0.18) }
        if option == selectedAnswer         { return .red.opacity(0.18) }
        return Color(.secondarySystemGroupedBackground)
    }

    private func capitalTextColor(_ option: String) -> Color {
        guard isAnswered else { return .primary }
        if option == question.correctAnswer { return .green }
        if option == selectedAnswer         { return .red }
        return .secondary
    }
}

// MARK: - Result View

struct ResultView: View {
    let score: Int
    let total: Int
    let continent: Continent
    let onPlayAgain: () -> Void
    let onBack: () -> Void

    private var percentage: Double { Double(score) / Double(total) }

    private var resultEmoji: String {
        if percentage >= 0.9 { return "🏆" }
        if percentage >= 0.7 { return "⭐️" }
        if percentage >= 0.5 { return "👍" }
        return "📚"
    }

    private var resultMessage: String {
        if percentage >= 0.9 { return "Outstanding!" }
        if percentage >= 0.7 { return "Great job!" }
        if percentage >= 0.5 { return "Not bad!" }
        return "Keep practicing!"
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(spacing: 20) {
                Text(resultEmoji)
                    .font(.system(size: 80))

                Text(resultMessage)
                    .font(.system(size: 28, weight: .bold))

                VStack(spacing: 4) {
                    Text("\(score) / \(total)")
                        .font(.system(size: 60, weight: .heavy))
                        .foregroundStyle(continent.color)
                    Text("correct")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            VStack(spacing: 12) {
                Button(action: onPlayAgain) {
                    Label("Play Again", systemImage: "arrow.clockwise")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(continent.color)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button(action: onBack) {
                    Text("Choose a Different Continent")
                        .font(.headline)
                        .foregroundStyle(continent.color)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(continent.color.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 44)
        }
    }
}
