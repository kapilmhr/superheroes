# iOS take home assessment

We'd like you to create a simple app about superheroes which displays data from an included local json server.

# Instructions
- App must be a native iOS app written in Swift. Use Xcode 16.2 or later.
- If you're familiar with SwiftUI use that please.
- 3rd party dependencies can be used where you feel it makes sense. Try and get by with as little as possible though.
- Incorporate good software development practices such as comments and tests.
- When requirements are unclear, choose a simple solution, or open an issue within this repo for clarification.
- Treat the local api server as if it was a remote server.
- If you are familiar with async await use that please.
- Handle basic accessibility concerns.
- For submission create a PR that provides:
    - an overview of your approach with a brief list of decisions you made and why
    - list any 3rd party dependencies you used and why
    - screenshots of the different screens and states
    - areas of improvement and future directions if you had more time

We'll be looking at the general architectural decisions you make, how data and interactions flow through the app, the cleanliness of the code itself, and how everything fits together. You should be aiming for understandable, extendable, and testable code.  

**If you have any technical issues with this assessment, you can create a GitHub issue that will be answered shortly by one of the Hireup development team.**

# Requirements

## Part 1
Create a searchable list and a detail screen

**Superhero list**
- search bar at the top, and a vertical list of super heroes under that populated with data from the api
- each super hero cell should display:
    - an image cropped as a circle
    - their `name`
    - their `biography.fullName` if it exists
- each super hero should open the detail screen when pressed
- the search bar should start empty with all heroes displayed. If a search term is entered the heroes should be searched and filtered by name via the api.
- if a search leads to no results, show a message where the list would be saying "No heroes found with the name {x}"

**Superhero detail**
- display an image and their name in the navigation bar.
UI:

<div>
<a href="example.png"><image width="200" src="example.png"></a>
<a href="example2.png"><image width="200" src="example2.png"></a>
<a href="example3.png"><image width="200" src="example3.png"></a>
</div>


# API set-up

Within this repo is a rest api and some data. You will need Node.js and NPM installed on your machine to get it running. 
A local server can then be started with:

```
npm install
npm start
```

### Endpoints

To retrieve a list of all characters:

```GET http://localhost:1337/superheroes```

To query for characters by their name:

```GET http://localhost:1337/superheroes?name_like=Iron```

This can be combined with filtering by other fields

```GET http://localhost:1337/superheroes?name_like=Iron&work.base_like=New%20York```

Details and more advanced queries can be found [here](https://github.com/typicode/json-server#routes)

### Response

An example response can be seen below.

```json
[
  {
    "id": 345,
    "name": "Iron Fist",
    "slug": "345-iron-fist",
    "powerstats": {
      "intelligence": 75,
      "strength": 55,
      "speed": 33,
      "durability": 50,
      "power": 95,
      "combat": 100
    },
    "appearance": {
      "gender": "Male",
      "race": "Human",
      "height": [
        "5'11",
        "180 cm"
      ],
      "weight": [
        "175 lb",
        "79 kg"
      ],
      "eyeColor": "Blue",
      "hairColor": "Blond"
    },
    "biography": {
      "fullName": "Danny Rand",
      "alterEgos": "No alter egos found.",
      "aliases": [
        "Daredevil",
        "Daniel Thomas Rand",
        "the Living Weapon",
        "Young Dragon",
        "Danny Rand"
      ],
      "placeOfBirth": "-",
      "firstAppearance": "Marvel Premiere #15 (May 1974)",
      "publisher": "Marvel Comics",
      "alignment": "good"
    },
    "work": {
      "occupation": "Adventurer; formerly co-owner of Rand-Meachum, Inc., bodyguard, private investigator, research assistant, warrior",
      "base": "New York"
    },
    "connections": {
      "groupAffiliation": "New Avengers, Heroes for Hire, Inc., Secret Defenders, Defenders, Misty Knight, Luke Cage",
      "relatives": "Wendell Rand-K'ai (father, deceased), Heather Duncan Rand (mother, deceased), Yu-Ti (adopted uncle), Miranda Rand-K'ai (half-sister), Lord Tuan (adopted paternal grandfather, deceased), Lady Ming (adopted paternal grandmother, deceased), Thomas Duncan (maternal grandfather)"
    },
    "images": {
      "xs": "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/xs/345-iron-fist.jpg",
      "sm": "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/sm/345-iron-fist.jpg",
      "md": "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/md/345-iron-fist.jpg",
      "lg": "https://cdn.rawgit.com/akabab/superhero-api/0.2.0/api/images/lg/345-iron-fist.jpg"
    }
  }
]
```
