//
//  ContentView.swift
//  Card Game
//
//  Created by Ali Sabry on 14/12/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard = "card9"
    @State var cpuCard = "card11"
    @State var playerScore = 0
    @State var cpuScore = 0
    
    var body: some View {
        ZStack {
            // Background
            Image("background-plain")
            VStack {
                // Logo
                Spacer()
                
                Image("logo")
                
                Spacer()
                HStack {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                Spacer()
                
                Button{
                    
                    dealCards()
                    
                }
                
                label: {
                    Image("button")
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    VStack{
                        
                        Text(String ("Player"))
                            .font(.headline)
                            .padding(.bottom)
                        
                        Text(String (playerScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    VStack{
                        Text("CPU")
                            .font(.headline)
                            .padding(.bottom)
                        Text(String (cpuScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    
                }
                .foregroundStyle(Color.white)
                Spacer()
            }
            .padding()
        }}
    
    func dealCards(){
        
        // Random cards value
        var randomPlayerCard = Int.random(in: 2...14)
        var randomCpuCard = Int.random(in: 2...14)
        
        //random card image
        playerCard = "card" + String(randomPlayerCard)
        cpuCard = "card" + String(randomCpuCard)
        
        //count player and cpu value
        if playerCard > cpuCard{
            playerScore += 1
        }
        else if cpuCard > playerCard{
            cpuScore += 1
        }
        else{
            cpuScore += 1
            playerScore += 1
        }
    }
    
    
}

#Preview {
    ContentView()
}
