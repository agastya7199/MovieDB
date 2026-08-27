//
//  MovieModel.swift
//  MovieDB
//
//  Created by Mouli Agastya on 8/27/26.
//

protocol MovieModel {
    var movieName: String { get }
    var movieRelease: String { get }
    var movieGenre: [String?] { get }
    var movieRating: Double { get }
    var movieImage: String { get }
    var movieRuntime: String { get }
    var movieLanguage: String { get }
    var movieOverview: String { get }
    static func getMovieList() -> [Movie]
}

struct Movie: MovieModel {
    let movieName: String
    let movieRelease: String
    let movieGenre: [String?]
    let movieRating: Double
    let movieImage: String
    let movieRuntime: String
    let movieLanguage: String
    let movieOverview: String
    
    static func getMovieList() -> [Movie] {
        return [
            Movie(movieName: "Ad Astra", movieRelease: "Sep 17 2019", movieGenre: ["Drama", "Science Fiction"], movieRating: 6.1, movieImage: "AdAstra", movieRuntime: "2hrs 16mins", movieLanguage: "EN", movieOverview: "The near future, a time when both hope and hardships drive humanity to look to the stars and beyond. While a mysterious phenomenon menaces to destroy life on planet Earth, astronaut Roy McBride undertakes a mission across the immensity of space and its many perils to uncover the truth about a lost expedition that decades before boldly faced emptiness and silence in search of the unknown."),
            Movie(movieName: "Star Wars: The Rise of Skywalker", movieRelease: "Dec 18 2019", movieGenre: ["Action", "Adventure", "Science Fiction"], movieRating: 6.1, movieImage: "Starwars", movieRuntime: "1hr 55mins", movieLanguage: "EN", movieOverview: "The near future, a time when both hope and hardships drive humanity to look to the stars and beyond. While a mysterious phenomenon menaces to destroy life on planet Earth, astronaut Roy McBride undertakes a mission across the immensity of space and its many perils to uncover the truth about a lost expedition that decades before boldly faced emptiness and silence in search of the unknown."),
            Movie(movieName: "Artemis Fowl", movieRelease: "Jun 12 2020", movieGenre: ["Adventure", "Fantasy", "Family", "Science Fiction"], movieRating: 6.1, movieImage: "ArtemisFowl", movieRuntime: "2hrs 5mins", movieLanguage: "EN", movieOverview: "The near future, a time when both hope and hardships drive humanity to look to the stars and beyond. While a mysterious phenomenon menaces to destroy life on planet Earth, astronaut Roy McBride undertakes a mission across the immensity of space and its many perils to uncover the truth about a lost expedition that decades before boldly faced emptiness and silence in search of the unknown."),
            Movie(movieName: "Ad Astra", movieRelease: "Sep 17 2019", movieGenre: ["Drama", "Science Fiction"], movieRating: 6.1, movieImage: "AdAstra", movieRuntime: "1hr 20mins", movieLanguage: "EN", movieOverview: "The near future, a time when both hope and hardships drive humanity to look to the stars and beyond. While a mysterious phenomenon menaces to destroy life on planet Earth, astronaut Roy McBride undertakes a mission across the immensity of space and its many perils to uncover the truth about a lost expedition that decades before boldly faced emptiness and silence in search of the unknown."),
            Movie(movieName: "Star Wars: The Rise of Skywalker", movieRelease: "Dec 18 2019", movieGenre: ["Action", "Adventure", "Science Fiction"], movieRating: 6.1, movieImage: "Starwars", movieRuntime: "", movieLanguage: "", movieOverview: "The near future, a time when both hope and hardships drive humanity to look to the stars and beyond. While a mysterious phenomenon menaces to destroy life on planet Earth, astronaut Roy McBride undertakes a mission across the immensity of space and its many perils to uncover the truth about a lost expedition that decades before boldly faced emptiness and silence in search of the unknown."),
        ]
    }
}
