import Foundation

class WeatherService {

    private let apiKey = "5b8bc4952427606b9c0e9a7086c6a4a4"   

    func fetchWeather(for city: String, completion: @escaping (WeatherResponse?) -> Void) {

        let urlString =
        "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric"

        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            if let data = data {
                let decoded = try? JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(decoded)
            } else {
                completion(nil)
            }
        }.resume()
    }
}
