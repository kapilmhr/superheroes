
# Table of Contents
- [SuperheroApp iOS](#superheroapp-ios)
    - [What has been Implemented](#what-has-been-implemented)
    - [Architecture Overview](#architecture-overview)
    - [File Structure](#file-structure)
    - [Screenshots](#screenshots)
    - [Additional Improvements](#additional-improvements-and-enhancements-suggestions)
- [iOS take home assessment](#ios-take-home-assessment)
	- [Instructions](#instructions)
	- [Requirements](#requirements)
	- [API Setup](#api-set-up)


# SuperheroApp iOS

## What has been Implemented

-   Implemented a **Superhero** app using **SwiftUI**, **async/await concurrency**, and **MVVM + Clean Architecture** principles.
    
-   Fetched and displayed a list of superheroes from a backend API using a layered approach:
    
    -   `APIService` handles network calls using `URLSession` and throws detailed custom errors (`APIError`).
        
    -   `SuperHeroRepository` abstracts data fetching logic.
        
    -   `SuperHeroUseCase` contains business logic for querying superheroes.
        
    -   `HeroListViewModel` manages UI state, fetching, and searching asynchronously using `@MainActor` isolation.
        
-   Search functionality implemented with debounced input handling using Combine's `@Published` and operators like `.debounce`, `.removeDuplicates`, `.filter`, and async cancellation with `Task`.
    
-   Comprehensive UI state management using a `ViewState` enum to represent states like `.idle`, `.loading`, `.loaded`, `.searchLoaded`, `.noResults`, `.error(String)`.
    
-   SwiftUI views designed to display a list of heroes and detailed hero information, with separate composable views and preview support.
    
-   Error handling and empty states are well accounted for in the UI.
    
-   Dependency injection used throughout for ease of testing and modularity.
    
-   Unit tests created for ViewModel to validate async fetching, searching, error handling, and state transitions using a mock use case.
    

## Architecture Overview

```mermaid
graph LR

    APIService --> SuperHeroRepository
    SuperHeroRepository --> SuperHeroUseCase
    SuperHeroUseCase --> HeroListViewModel
    HeroListViewModel --> |Published States| SwiftUIView
    SwiftUIView --> |User Events| HeroListViewModel
 
```
-   **APIService** — Responsible for networking, decoding JSON into `[Superhero]`, and error management.
    
-   **Repository** — Abstracts data layer, fetches superheroes from APIService.
    
-   **UseCase** — Contains business logic, performs queries and filtering if needed.
    
-   **ViewModel** — ObservableObject exposing published properties for UI binding, uses async/await to call UseCase.
    
-   **View** — SwiftUI views observing ViewModel’s state to update UI reactively.
    

----------
## File Structure
```
SuperHeroApp/
├── Data/
│   ├── ApiService/
│   │   └── SuperHeroApiService.swift
│   └── SuperHeroRepository/
│       └── SuperHeroRepository.swift
├── Domain/
│   └── UseCases/
│       └── SuperHeroUsecase.swift
├── Model/
│   ├── SuperHero.swift
│   └── ViewState.swift
├── ViewModel/
│   └── HeroListViewModel.swift
├── View/
│   ├── DetailView/
│   │   ├── HeroDetailView.swift
│   │   └── HeroDetailInfoView.swift
│   ├── HeroListView.swift
│   ├── ErrorView.swift
│   └── NoResultsView.swift
```
## Screenshots

<div>
<a href="screenshots/Home.png"><image width="200" src="screenshots/Home.png"></a>
<a href="screenshots/SearchResult.png"><image width="200" src="screenshots/SearchResult.png"></a>
<a href="screenshots/Noresults.png"><image width="200" src="screenshots/Noresults.png"></a>
<a href="screenshots/DetailView.png"><image width="200" src="screenshots/DetailView.png"></a>

</div>

### Extras (HeroDetailInfoView.swift)
<div>
<a href="screenshots/BonusDetail1.png"><image width="200" src="screenshots/BonusDetail1.png"></a>
<a href="screenshots/BonusDetail2.png"><image width="200" src="screenshots/BonusDetail2.png"></a>

</div>

## Additional Improvements and Enhancements (Suggestions)

-   **Distinct Responsibilities:** Consider merging UseCase and Repository if the business logic is minimal, or alternatively, expand UseCase for advanced domain logic to keep separation clear.
    
-   **Offline Caching:** Add local caching mechanism (e.g., Core Data or Realm) to support offline viewing and reduce network calls.
    
-   **Error Reporting:** Implement more detailed user-friendly error messages and retry mechanisms in UI.
    
-   **UI/UX Enhancements:**
    
    -   Add pull-to-refresh in the hero list.
        
    -   Show loading spinners or skeleton UI while fetching data.
        
    -   Add smooth animations for list updates and detail view transitions.
        
-   **Pagination:** Support paginated loading for the hero list to improve performance.
    
-   **Combine & Async Integration:** Refactor Combine search pipeline fully to Swift Concurrency’s `AsyncStream` for more idiomatic async code.
    
-   **Dependency Injection:** Use a DI framework or a service locator pattern for easier swapping of dependencies in large-scale apps.
    
-   **Accessibility:** Improve VoiceOver support, dynamic type, and contrast for better accessibility compliance.
    
-   **UI Testing:** Add SwiftUI snapshot tests and UI tests to validate screen rendering under different states (loading, error, no results).
    
-   **Modularization:** Split app into modules (`Core`, `components`) for better maintainability and parallel development.
    
-   **Continuous Integration:** Integrate with CI tools (GitHub Actions, Bitrise) to automate builds and tests.
    
-   **Localization:** Prepare app for multi-language support.

-   **Code Style & Linting:** Integrate **SwiftLint** to enforce consistent coding conventions, catch anti-patterns, and maintain high code quality across the team.

-----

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