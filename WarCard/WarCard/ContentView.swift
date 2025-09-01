//
//  ContentView.swift
//  WarCard
//
//  Created by Gabriel Netto on 28/08/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard : String = "back"
    @State var computerCard : String = "back"
    
    @State var playerScore : Int = 0
    @State var computerScore : Int = 0
    
    
    var body: some View {
        
        ZStack {
            Image("background-plain")
                .resizable()
                .ignoresSafeArea()
            
            VStack{
                Spacer()
                Image("logo")
                Spacer()
    
                HStack {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(computerCard)
                    Spacer()
                }
                Spacer()
                
                 //Image("button")
              
                Button(action: {
                    deal()
                }, label: {
                    Image("button")
                })
                .foregroundStyle(.white)
                
                Spacer()
                HStack {
                    Spacer()
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.2))
                            .frame(width: 100, height: 100)
                            
                            
                        VStack() {
                            Text("Player")
                                .font(.headline)
                                .padding(.bottom, 10.0)
                                
                            Text(String(playerScore))
                                .font(.largeTitle)
                                .bold()
                        }
                    }
                    
                    Spacer()
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.2))
                            .frame(width: 100, height: 100)
                        VStack() {
                            Text("CPU")
                                .font(.headline)
                                .padding(.bottom, 10.0)
                            Text(String(computerScore))
                                .font(.largeTitle)
                                .bold()
                            
                        }}
                    Spacer()
                    
                }
                .foregroundStyle(.white)
                .shadow(radius: 5)
                
                Spacer()
                
            
                }
            
                
            }
        }
    
    func deal () {
        var playerCardValue = Int.random(in: 2...13)
        playerCard = "card" + String(playerCardValue)
        print("player: ",(playerCard))
        var computerCardValue = Int.random(in: 2...13)
            computerCard = "card" + String(computerCardValue)
            print("cpu: ",(computerCard))
        if playerCardValue > computerCardValue {
            playerScore += 1
        }
        else if computerCardValue > playerCardValue {
            computerScore += 1
        }
        else  {
            print( "Draw")
        }
        
    }

}

#Preview {
    ContentView()
}
