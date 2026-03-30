//
//  QuizModeView.swift
//  geo-master
//

import SwiftUI

struct QuizModeView: View {
    let continent: Continent
    @ObservedObject var streakManager: StreakManager

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            VStack(spacing: 40) {
                // Continent hero
                VStack(spacing: 10) {
                    Text(continent.emoji)
                        .font(.system(size: 72))
                    Text(continent.rawValue)
                        .font(.system(size: 28, weight: .bold))
                    Text("Choose your quiz type")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 24)

                // Mode cards
                VStack(spacing: 14) {
                    ForEach(QuizMode.allCases, id: \.self) { mode in
                        NavigationLink {
                            QuizView(continent: continent, mode: mode, streakManager: streakManager)
                        } label: {
                            ModeCard(mode: mode, continent: continent)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)

                Spacer()
            }
        }
        .navigationTitle(continent.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Mode Card

struct ModeCard: View {
    let mode: QuizMode
    let continent: Continent

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(continent.color.opacity(0.15))
                    .frame(width: 56, height: 56)
                Image(systemName: mode.icon)
                    .font(.system(size: 22))
                    .foregroundStyle(continent.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(mode.rawValue)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(mode.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color(.tertiaryLabel))
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
