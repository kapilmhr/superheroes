//
//  HeroDetailView.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//

import SwiftUI

struct HeroDetailInfoView: View {
    let hero: Superhero
    
    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                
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
                
                VStack(spacing: 4) {
                    Text(hero.name)
                        .font(.largeTitle.bold())
                }
                
                SectionView(title: "Power Stats") {
                    StatGrid(stats: hero.powerstats)
                }
                
                // Biography
                SectionView(title: "Biography") {
                    InfoRow(title: "Full Name", value: hero.biography.fullName)
                    InfoRow(title: "Alter Egos", value: hero.biography.alterEgos)
                    InfoRow(title: "Place of Birth", value: hero.biography.placeOfBirth)
                    InfoRow(title: "First Appearance", value: hero.biography.firstAppearance)
                    InfoRow(title: "Publisher", value: hero.biography.publisher ?? "Unknown")
                    InfoRow(title: "Alignment", value: hero.biography.alignment.capitalized)
                }
                
                //  Appearance
                SectionView(title: "Appearance") {
                    InfoRow(title: "Gender", value: hero.appearance.gender)
                    InfoRow(title: "Race", value: hero.appearance.race ?? "Unknown")
                    InfoRow(title: "Height", value: hero.appearance.height.joined(separator: ", "))
                    InfoRow(title: "Weight", value: hero.appearance.weight.joined(separator: ", "))
                    InfoRow(title: "Eye Color", value: hero.appearance.eyeColor)
                    InfoRow(title: "Hair Color", value: hero.appearance.hairColor)
                }
                
                // Work
                SectionView(title: "Work") {
                    InfoRow(title: "Occupation", value: hero.work.occupation)
                    InfoRow(title: "Base", value: hero.work.base)
                }
                
                //  Connections
                SectionView(title: "Connections") {
                    InfoRow(title: "Group Affiliation", value: hero.connections.groupAffiliation)
                    InfoRow(title: "Relatives", value: hero.connections.relatives)
                }
            }
            .padding()
        }
        .navigationTitle(hero.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SectionView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.red)
            
            VStack(alignment: .leading, spacing: 6) {
                content
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct InfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text("\(title):")
                .fontWeight(.semibold)
            Spacer()
            Text(value)
                .multilineTextAlignment(.trailing)
        }
    }
}

struct StatGrid: View {
    let stats: Superhero.Powerstats
    
    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            StatItem(title: "Intelligence", value: stats.intelligence)
            StatItem(title: "Strength", value: stats.strength)
            StatItem(title: "Speed", value: stats.speed)
            StatItem(title: "Durability", value: stats.durability)
            StatItem(title: "Power", value: stats.power)
            StatItem(title: "Combat", value: stats.combat)
        }
    }
}

struct StatItem: View {
    let title: String
    let value: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            ProgressView(value: Float(value) / 100.0)
                .accentColor(.red)
            Text("\(value)")
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    HeroDetailInfoView(hero: .mock)
}


