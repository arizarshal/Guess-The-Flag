//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Paul Hudson on 11/10/2023.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)

    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var userScore = 0
    @State private var scoreMessage = ""
    
    //limit game round
    let totalRounds = 8
    @State private var questionCount = 0
    @State private var gameOver = false
    @State private var finalMessage = ""

//  Game Reset  Animation
    @State private var isResetting = false
    
    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
                .ignoresSafeArea()

            VStack(spacing: 15) {
                Spacer()

                Text("Guess the Flag")
//                using viewModifier "ProminentTitle"
                    .prominentTitle(color: .cyan)

                VStack(spacing: 15) {
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))

                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                    }

                    ForEach(0..<3) { number in
                        Button {
                            flagTapped(number)
                        } label: {
                            //extracting repeated UI into a reusable custom view.
                            FlagImage(imageName: countries[number])
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                .scaleEffect(isResetting ? 0.6 : 1)
                .opacity(isResetting ? 0 : 1)
                .animation(.easeInOut(duration: 0.6), value: isResetting)

                Spacer()
                Spacer()
                
                let currentRound = min(questionCount + 1, totalRounds)
                
                VStack(spacing: 6) {
                    Text("Round \(currentRound) of \(totalRounds)")
                        .foregroundStyle(.white)
                    
                    Text("Score: \(userScore)")
                        .foregroundStyle(.white)
                        .font(.title.bold())
                }
                

                Spacer()
            }
            .padding()
        }
        //round over alert
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("\(scoreMessage)\n\nYour score is \(userScore)")
        }
        //game over alert
        .alert("Game Over ❌", isPresented: $gameOver) {
            Button("Restart", action: restartGame)
        } message: {
            Text("\(finalMessage)\n\nFinal Score: \(userScore)/8")
        }

    }
    
   

    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            scoreMessage = "Good job! 👍🏻"
            userScore += 1
        } else {
            scoreTitle = "Wrong"
            scoreMessage = "Wrong! ❌ Thats the flag of \(countries[number])."
            userScore -= 1
        }
        if questionCount == 8 {
            endGame()
        }else {
            showingScore = true
        }
    }

    func askQuestion() {
        questionCount += 1
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func endGame() {
        if userScore >= 6 {
            finalMessage = "Excellent! 🌟"
        } else if userScore >= 4 {
            finalMessage = "Good effort 👍"
        } else {
            finalMessage = "Keep practicing 💪"
        }

        // Start reset animation
        withAnimation {
            isResetting = true
        }

        // Delay game over alert slightly (feels smoother)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            gameOver = true
        }
    }

    
    func restartGame() {
        userScore = 0
        questionCount = 0
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        gameOver = false
        
//        Animate back in
        withAnimation {
            isResetting = false
        }
    }
}

#Preview {
    ContentView()
}
