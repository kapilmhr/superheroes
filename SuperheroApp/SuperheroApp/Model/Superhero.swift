//
//  Hero.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 30/5/2025.
//


import Foundation

struct Superhero: Identifiable, Decodable {
    let id: Int
    let name: String
    let slug: String
    let powerstats: Powerstats
    let appearance: Appearance
    let biography: Biography
    let work: Work
    let connections: Connections
    let images: Images
    
    struct Powerstats: Decodable {
        let intelligence: Int
        let strength: Int
        let speed: Int
        let durability: Int
        let power: Int
        let combat: Int
    }
    
    struct Appearance: Decodable {
        let gender: String
        let race: String?
        let height: [String]
        let weight: [String]
        let eyeColor: String
        let hairColor: String
    }
    
    struct Biography: Decodable {
        let fullName: String
        let alterEgos: String
        let aliases: [String]
        let placeOfBirth: String
        let firstAppearance: String
        let publisher: String?
        let alignment: String
    }
    
    struct Work: Decodable {
        let occupation: String
        let base: String
    }
    
    struct Connections: Decodable {
        let groupAffiliation: String
        let relatives: String
    }
    
    struct Images: Decodable {
        let xs: String
        let sm: String
        let md: String
        let lg: String
    }
}

extension Superhero {
    static let mock: Superhero = Superhero(
        id: 345,
        name: "Iron Fist",
        slug: "345-iron-fist",
        powerstats: .init(
            intelligence: 75,
            strength: 55,
            speed: 33,
            durability: 50,
            power: 95,
            combat: 100
        ),
        appearance: .init(
            gender: "Male",
            race: "Human",
            height: ["5'11", "180 cm"],
            weight: ["175 lb", "79 kg"],
            eyeColor: "Blue",
            hairColor: "Blond"
        ),
        biography: .init(
            fullName: "Danny Rand",
            alterEgos: "No alter egos found.",
            aliases: ["Daredevil", "Daniel Thomas Rand", "the Living Weapon", "Young Dragon", "Danny Rand"],
            placeOfBirth: "-",
            firstAppearance: "Marvel Premiere #15 (May 1974)",
            publisher: "Marvel Comics",
            alignment: "good"
        ),
        work: .init(
            occupation: "Adventurer; formerly co-owner of Rand-Meachum, Inc., bodyguard, private investigator, research assistant, warrior",
            base: "New York"
        ),
        connections: .init(
            groupAffiliation: "New Avengers, Heroes for Hire, Inc., Secret Defenders, Defenders, Misty Knight, Luke Cage",
            relatives: "Wendell Rand-K'ai (father, deceased), Heather Duncan Rand (mother, deceased), Yu-Ti (adopted uncle), Miranda Rand-K'ai (half-sister), Lord Tuan (adopted paternal grandfather, deceased), Lady Ming (adopted paternal grandmother, deceased), Thomas Duncan (maternal grandfather)"
        ),
        images: .init(
            xs: "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/xs/345-iron-fist.jpg",
            sm: "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/sm/345-iron-fist.jpg",
            md: "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/md/345-iron-fist.jpg",
            lg: "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/lg/345-iron-fist.jpg"
        )
    )
}
