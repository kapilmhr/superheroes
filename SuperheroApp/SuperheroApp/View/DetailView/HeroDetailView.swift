//
//  HeroDetailView.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import SwiftUI

struct HeroDetailView: View {
    let hero: Superhero
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
                AsyncImage(url: URL(string: hero.images.lg)) { phase in
                    if let image = phase.image {
                        ZStack {
                            Circle()
                                .stroke(Color.gray, lineWidth: 2)
                                .frame(width: 150, height: 150)
                            
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 140, height: 140)
                                .clipShape(Circle())
                        }
                        .accessibilityLabel("Hero image")
                    } else if phase.error != nil {
                        Circle()
                            .fill(Color.red.opacity(0.2))
                            .frame(width: 150, height: 150)
                            .overlay(Text("!").font(.largeTitle))
                            .accessibilityLabel("Image failed to load")
                    } else {
                        Circle()
                            .fill(Color.gray.opacity(0.1))
                            .frame(width: 150, height: 150)
                            .overlay(ProgressView())
                            .accessibilityLabel("Loading hero image")
                    }
                }
            }
            .padding()
        }
        .navigationTitle(hero.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    HeroDetailView(hero: .mock)
}
