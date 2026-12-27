//
//  WorkoutCard.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 27/12/26.
//

import SwiftUI

struct Workout {
    let id: Int
    let title: String
    let image: String
    let tintColor: Color
    let duration: String
    let date: String
    let calories: String
        
}

struct WorkoutCard: View {
    @State var workout: Workout
    var body: some View {
        HStack {
            Image(systemName: workout.image)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
                .foregroundColor(workout.tintColor)
                .padding()
                .background(.gray.opacity(0.1))
                .cornerRadius(10)
            VStack(spacing: 10) {
                HStack {
                    Text(workout.title)
                        .font(.title3)
                        .bold()
                    Spacer()
                    Text(workout.duration)
                }
                HStack {
                    Text(workout.date)
                    Spacer()
                    Text(workout.calories)
                    
                }
            }
        }.padding()
    }
}

#Preview {
    WorkoutCard(workout: Workout(id: 1, title: "Running", image: "figure.run", tintColor: Color.green, duration: "23 Mins", date: "December 27", calories: "341"))
}
