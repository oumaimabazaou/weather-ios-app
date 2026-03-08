import SwiftUI
import Foundation

class WeatherViewModel: ObservableObject {

    @Published var currentWeather: WeatherResponse?
    @Published var isLoading = false

    private let service = WeatherService()

    func loadWeather(for city: String) {
        isLoading = true

        service.fetchWeather(for: city) { result in
            DispatchQueue.main.async {
                self.currentWeather = result
                self.isLoading = false
            }
        }
    }
}
