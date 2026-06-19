//
//  PassportData.swift
//  PassportApp
//
//  Created for NIT3213 Assignment 2.
//

import CoreLocation
import Foundation

struct PassportProfile {
    let name: String
    let birthday: String
    let nationality: String
    let photoAssetName: String
}

struct TravelCountry {
    let name: String
    let code: String
    let capital: String
    let visitedDate: String
    let coordinate: CLLocationCoordinate2D
    let mapDistance: CLLocationDistance
    let timeZoneIdentifier: String
    let overview: String
    let attractions: [String]

    func currentLocalTime() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        formatter.timeZone = TimeZone(identifier: timeZoneIdentifier)
        return formatter.string(from: Date())
    }
}

enum PassportSampleData {
    static let profile = PassportProfile(
        name: "Xiao Xiao",
        birthday: "1 May 1999",
        nationality: "Australian",
        photoAssetName: "ProfilePhoto"
    )

    static let countries: [TravelCountry] = [
        TravelCountry(
            name: "Japan",
            code: "JP",
            capital: "Tokyo",
            visitedDate: "April 2024",
            coordinate: CLLocationCoordinate2D(latitude: 35.6762, longitude: 139.6503),
            mapDistance: 850_000,
            timeZoneIdentifier: "Asia/Tokyo",
            overview: "Japan combines modern city life with historic temples, gardens and mountain scenery. The trip focused on Tokyo, Kyoto and Osaka.",
            attractions: ["Senso-ji Temple", "Fushimi Inari Shrine", "Osaka Castle"]
        ),
        TravelCountry(
            name: "France",
            code: "FR",
            capital: "Paris",
            visitedDate: "July 2023",
            coordinate: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
            mapDistance: 700_000,
            timeZoneIdentifier: "Europe/Paris",
            overview: "France is known for art, architecture, food and walkable city streets. Paris was the main stop, with museums and riverside views.",
            attractions: ["Eiffel Tower", "Louvre Museum", "Notre-Dame Cathedral"]
        ),
        TravelCountry(
            name: "Singapore",
            code: "SG",
            capital: "Singapore",
            visitedDate: "January 2025",
            coordinate: CLLocationCoordinate2D(latitude: 1.3521, longitude: 103.8198),
            mapDistance: 140_000,
            timeZoneIdentifier: "Asia/Singapore",
            overview: "Singapore is compact, clean and easy to explore by public transport. It offers gardens, skyline views and a strong food culture.",
            attractions: ["Gardens by the Bay", "Marina Bay Sands", "Sentosa Island"]
        ),
        TravelCountry(
            name: "Canada",
            code: "CA",
            capital: "Ottawa",
            visitedDate: "September 2022",
            coordinate: CLLocationCoordinate2D(latitude: 45.4215, longitude: -75.6972),
            mapDistance: 1_000_000,
            timeZoneIdentifier: "America/Toronto",
            overview: "Canada offers large natural landscapes and relaxed cities. The visit included parks, museums and waterfront walks.",
            attractions: ["Parliament Hill", "Rideau Canal", "National Gallery of Canada"]
        ),
        TravelCountry(
            name: "New Zealand",
            code: "NZ",
            capital: "Wellington",
            visitedDate: "November 2024",
            coordinate: CLLocationCoordinate2D(latitude: -41.2865, longitude: 174.7762),
            mapDistance: 850_000,
            timeZoneIdentifier: "Pacific/Auckland",
            overview: "New Zealand is famous for dramatic coastlines, mountains and friendly small cities. Wellington and nearby nature walks were highlights.",
            attractions: ["Wellington Cable Car", "Museum of New Zealand Te Papa Tongarewa", "Mount Victoria"]
        )
    ]
}
