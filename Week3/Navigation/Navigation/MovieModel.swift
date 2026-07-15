//
//  MovieModel.swift
//  CustomModifier
//
//  Created by Mohamed Adel on 15/07/2026.
//

import Foundation

struct Movie: Hashable {
    
    let name: String
    let director: String
    let year: Int
    let rating: Double
    
}

extension Movie {
    static let parisTexas = Movie(name: "Paris Texas", director: "Wim Wenders", year: 1974, rating: 8.2)
    static let goodfellas = Movie(name: "Goodfellas", director: "Martin Scorsese", year: 1990, rating: 8.7)
    static let pulpFiction = Movie(name: "Pulp Fiction", director: "Quentin Tarantino", year: 1994, rating: 8.9)
    static let seven = Movie(name: "Seven", director: "David Fincher", year: 1995, rating: 8.6)
    static let theGame = Movie(name: "The Game", director: "David Fincher", year: 1997, rating: 7.7)
    static let fightClub = Movie(name: "Fight Club", director: "David Fincher", year: 1999, rating: 8.8)
    static let americanBeauty = Movie(name: "American Beauty", director: "Sam Mendes", year: 1999, rating: 8.3)
    static let birdman = Movie(name: "Birdman", director: "Alejandro G. Iñárritu", year: 2014, rating: 7.7)
    static let trainingDay = Movie(name: "Training Day", director: "Antoine Fuqua", year: 2001, rating: 7.7)
    static let cityOfGod = Movie(name: "City of God", director: "Fernando Meirelles", year: 2002, rating: 8.6)
    static let catchMeIfYouCan = Movie(name: "Catch Me If You Can", director: "Steven Spielberg", year: 2002, rating: 8.1)
    static let mysticRiver = Movie(name: "Mystic River", director: "Clint Eastwood", year: 2003, rating: 7.9)
    static let killBill1 = Movie(name: "Kill Bill Vol. 1", director: "Quentin Tarantino", year: 2003, rating: 8.2)
    static let oldboy = Movie(name: "Oldboy", director: "Park Chan-wook", year: 2003, rating: 8.4)
    static let troy = Movie(name: "Troy", director: "Wolfgang Petersen", year: 2004, rating: 7.2)
    static let collateral = Movie(name: "Collateral", director: "Michael Mann", year: 2004, rating: 7.5)
    static let blackSwan = Movie(name: "Black Swan", director: "Darren Aronofsky", year: 2010, rating: 8.0)
    static let drive = Movie(name: "Drive", director: "Nicolas Winding Refn", year: 2011, rating: 7.8)
    static let gravity = Movie(name: "Gravity", director: "Alfonso Cuarón", year: 2013, rating: 7.7)
    static let locke = Movie(name: "Locke", director: "Steven Knight", year: 2013, rating: 7.6)
    static let theWolfOfWallStreet = Movie(name: "The Wolf of Wall Street", director: "Martin Scorsese", year: 2013, rating: 8.2)
    static let theLobster = Movie(name: "The Lobster", director: "Yorgos Lanthimos", year: 2015, rating: 7.1)
    static let sunshine = Movie(name: "Sunshine", director: "Danny Boyle", year: 2007, rating: 7.3)
    static let babylon = Movie(name: "Babylon", director: "Damien Chazelle", year: 2022, rating: 7.2)

    static let all: [Movie] = [
        parisTexas, goodfellas, pulpFiction, seven, theGame, fightClub,
        americanBeauty, birdman, trainingDay, cityOfGod, catchMeIfYouCan,
        mysticRiver, killBill1, oldboy, troy, collateral, blackSwan,
        drive, gravity, locke, theWolfOfWallStreet, theLobster,
        sunshine, babylon
    ]
}
