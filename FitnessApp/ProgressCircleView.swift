//
//  ProgressCircleView.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 25/12/26.
//

import SwiftUI

struct ProgressCircleView: View {
    @Binding var progress: Int
    var goal: Int
    var color: Color
    private let width: CGFloat = 28
    
    var body: some View {
        ZStack {
            Circle().stroke(color.opacity(0.3),lineWidth: 30)
            Circle().trim(from: 0, to: CGFloat(progress) / CGFloat(goal))
                .stroke(.red,style: StrokeStyle(lineWidth: width, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(radius: 5)
        }.padding()
    }
}

#Preview {
    ProgressCircleView(progress: .constant(100), goal: 200, color: .red)
}
