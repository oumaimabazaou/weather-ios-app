import Foundation

struct WeatherResponse: Codable {
    let main: Main
    let wind: Wind
    let weather: [Weather]
}

struct Main: Codable {
    let temp: Double
    let humidity: Int
    let pressure: Int
}

struct Wind: Codable {
    let speed: Double
}

struct Weather: Codable {
    let main: String
}
