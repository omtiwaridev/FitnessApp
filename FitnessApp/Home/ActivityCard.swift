//
//  ActivityCard.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 26/12/26.
//

import SwiftUI

struct Activity: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let image: String
    let tintColor: Color
    let amount: String
}

struct ActivityCard: View {
    let activity: Activity
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header
            Spacer()
            Text(activity.amount)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(activity.tintColor)
        }.padding(16)
            .frame(maxWidth: .infinity,
            minHeight: 130,
                   alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.secondary.opacity(0.1))
            }.accessibilityElement(children: .combine)
    }
}

// MARK: - Subviews
private extension ActivityCard {
    var header: some View {
        HStack(alignment: .top, spacing: 8) {

                    VStack(alignment: .leading, spacing: 4) {

                        Text(activity.title)
                            .font(.headline)
                            .lineLimit(1)

                        Text(activity.subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }

                    Spacer()

            Image(systemName: activity.image)
                        .font(.title3)
                        .foregroundStyle(activity.tintColor)
                        .accessibilityHidden(true)
                }
    }
}

#Preview {
    ActivityCard(activity: Activity(id: 0, title: "Today Steps", subtitle: "Goal 12,000", image: "figure.walk", tintColor: .green, amount: "9812"))
}
