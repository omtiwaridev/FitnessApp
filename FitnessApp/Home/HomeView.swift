//
//  HomeView.swift
//  FitnessApp
//
//  Created by Lakshya Tiwari on 25/12/26.
//

import SwiftUI

struct HomeView: View {
    @State var calories: Int = 123
    @State var active: Int = 52
    @State var stand: Int = 8
    
    var mockActivities = [
        Activity(id: 0, title: "Today Steps", subtitle: "Goal 12,000",
                 image: "figure.walk", tintColor: .green, amount: "9815"),
        
        Activity(id: 1, title: "Today", subtitle: "Goal 1,000",
                 image: "figure.walk", tintColor: .blue,
                 amount: "810"),
        
        Activity(id: 2, title: "Today Steps", subtitle: "Goal 2,000", image: "figure.walk", tintColor: .red, amount: "912"),
        
        Activity(id: 3, title: "Today Steps", subtitle: "Goal 11,000", image: "figure.run", tintColor: .pink, amount: "7810")
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment:.leading) {
                Text("Welcome")
                    .font(.largeTitle)
                    .padding()
                HStack {
                    Spacer()
                    VStack {
                        VStack(alignment: .leading,spacing: 8) {
                          Text("Calories")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.red)
                            Text("123 cal")
                                .bold()
                        }.padding(.bottom)
                        
                        VStack(alignment: .leading,spacing: 8) {
                           Text("Active")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.green)
                            Text("52 Mins")
                                .bold()
                        }.padding(.bottom)
                        
                        VStack(alignment: .leading,spacing: 8) {
                           Text("Stand")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.green)
                            Text("8 hours")
                                .bold()
                        }.padding(.bottom)
                        
                    }
                    Spacer()
                    
                    ZStack {

                        ProgressCircleView(
                            progress: calories,
                            goal: 600,
                            color: .red
                        )

                        ProgressCircleView(
                            progress: active,
                            goal: 60,
                            color: .green
                        )
                        .padding(20)

                        ProgressCircleView(
                            progress: stand,
                            goal: 12,
                            color: .blue
                        )
                        .padding(40)
                    }
                    .frame(width: 180, height: 180)
                    
                    Spacer()
                }
                .padding()
                
                HStack{
                    Text("Fitness Activity")
                        .font(.title2)
                    Spacer()
                    Button {
                        print("Show More")
                    } label: {
                        Text("Show More")
                            .padding(.all,10)
                            .foregroundColor(.white)
                            .background(.blue)
                            .cornerRadius(10)
                    }
                }.padding(.horizontal)
                
                LazyVGrid(columns: Array(repeating: GridItem(spacing: 20), count: 2)) {
                    ForEach(mockActivities, id: \.id) { activity in
                        ActivityCard(activity: activity)
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
