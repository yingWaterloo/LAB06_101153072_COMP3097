//
//  ContentView.swift
//  lab6
//
//  Created by Ying Wu on 2026-02-16.
//

import SwiftUI

struct ContentView: View {

    @State private var output: Int = 0
    @State private var step: Int = 2

    var body: some View {

        VStack {

            // Title
            Text("Lab Exercise")
                .font(.title2)
                .fontWeight(.bold)
                .frame(width: 220, height: 40)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.black, lineWidth: 2)
                )
                .padding(.top, 10)


            Spacer().frame(height: 10)

            // Main card container
            VStack(spacing: 20) {

                // App Logo 
                Image("logo")     // <-- add logo.png to Assets
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 70)

                // Output box
                Text("\(output)")
                    .font(.system(size: 34, weight: .bold))
                    .frame(width: 140, height: 45)
                    .background(Color.white)
                    .cornerRadius(6)
                    .shadow(radius: 1)

                // - and + buttons
                HStack(spacing: 30) {

                    Button(action: {
                        output -= step
                    }) {
                        Text("-")
                            .font(.largeTitle)
                            .frame(width: 80, height: 50)
                            .background(Color.gray.opacity(0.6))
                            .foregroundColor(.black)
                            .cornerRadius(6)
                    }

                    Button(action: {
                        output += step
                    }) {
                        Text("+")
                            .font(.largeTitle)
                            .frame(width: 80, height: 50)
                            .background(Color.gray.opacity(0.6))
                            .foregroundColor(.black)
                            .cornerRadius(6)
                    }
                }

                // Reset + Step buttons
                HStack(spacing: 25) {

                    Button(action: {
                        output = 0
                    }) {
                        Text("Reset")
                            .fontWeight(.bold)
                            .frame(width: 90, height: 45)
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }

                    Button(action: {
                        step = (step == 1) ? 2 : 1
                    }) {
                        Text("Step = \(step)")
                            .fontWeight(.bold)
                            .frame(width: 110, height: 45)
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(6)
                    }
                }

            }
            .padding(25)
            .background(Color(red: 0.95, green: 0.85, blue: 0.55)) // yellow card
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color.blue, lineWidth: 2)
            )
            .padding()

            Spacer()
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
