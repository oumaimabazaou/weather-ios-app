import SwiftUI

struct CityRow: View {

    @StateObject private var vm = WeatherViewModel()
    let city: String

    var body: some View {
        HStack {
            Text(city).font(.headline)

            Spacer()

            if let weather = vm.currentWeather {
                Text("\(Int(weather.main.temp))°C")
                Text(weather.weather.first?.main ?? "")
            } else {
                ProgressView()
                    .onAppear { vm.loadWeather(for: city) }
            }
        }
    }
}
