//
//  HomeView.swift
//  geo-master
//

import SwiftUI

struct HomeView: View {
    @StateObject private var streakManager = StreakManager()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        // Header
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("GeoMaster")
                                    .font(.system(size: 34, weight: .bold))
                                Text("Pick a continent to start")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text("🌐")
                                .font(.system(size: 48))
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                        .padding(.bottom, 28)

                        // Continent cards
                        VStack(spacing: 14) {
                            ForEach(Continent.allCases, id: \.self) { continent in
                                NavigationLink {
                                    QuizModeView(continent: continent, streakManager: streakManager)
                                } label: {
                                    ContinentCard(
                                        continent: continent,
                                        streak: streakManager.streaks[continent] ?? 0
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Continent Card

struct ContinentCard: View {
    let continent: Continent
    let streak: Int

    var body: some View {
        HStack(spacing: 16) {
            // Icon circle
            ZStack {
                Circle()
                    .fill(continent.color.opacity(0.15))
                    .frame(width: 58, height: 58)
                Text(continent.emoji)
                    .font(.system(size: 28))
            }

            // Name + count
            VStack(alignment: .leading, spacing: 3) {
                Text(continent.rawValue)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text("\(CountryData.countries(for: continent).count) countries")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Streak badge
            HStack(spacing: 4) {
                Text("🔥")
                    .font(.system(size: 18))
                Text("\(streak)")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(streak > 0 ? .orange : Color(.tertiaryLabel))
                    .contentTransition(.numericText())
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color(.tertiaryLabel))
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    HomeView()
}
