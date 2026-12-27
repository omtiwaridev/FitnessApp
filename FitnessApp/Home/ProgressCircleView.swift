//
//  ProgressCircleView.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 25/12/26.
//

import SwiftUI

struct ProgressCircleView: View {

    let progress: Int
    let goal: Int
    let color: Color
    var lineWidth: CGFloat = 16

    private var progressPercentage: Double {
        guard goal > 0 else { return 0 }

        return min(
            max(Double(progress) / Double(goal), 0),
            1
        )
    }

    var body: some View {
        ZStack {
            // Background track
            Circle()
                .stroke(
                    color.opacity(0.2),
                    lineWidth: lineWidth
                )

            // Progress indicator
            Circle()
                .trim(
                    from: 0,
                    to: progressPercentage
                )
                .stroke(
                    color,
                    style: StrokeStyle(
                        lineWidth: lineWidth,
                        lineCap: .round
                    )
                )
                .rotationEffect(.degrees(-90))
        }
        .padding(lineWidth / 2)
        .animation(
            .easeInOut(duration: 0.8),
            value: progressPercentage
        )
        .accessibilityLabel("Progress")
        .accessibilityValue(
            "\(Int(progressPercentage * 100)) percent"
        )
    }
}

#Preview {
    VStack(spacing: 30) {

        ProgressCircleView(
            progress: 100,
            goal: 200,
            color: .red
        )

        ProgressCircleView(
            progress: 75,
            goal: 100,
            color: .green
        )
        .frame(width: 150, height: 150)

        ProgressCircleView(
            progress: 10,
            goal: 12,
            color: .blue,
            lineWidth: 12
        )
        .frame(width: 120, height: 120)
    }
    .padding()
}
