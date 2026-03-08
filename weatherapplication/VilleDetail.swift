import SwiftUI

struct VilleDetail: View {

    @StateObject private var vm = WeatherViewModel()
    let city: String

    var body: some View {
        VStack(spacing: 20) {

            if vm.isLoading {
                ProgressView("Loading…")
            } else if let weather = vm.currentWeather {

                Text(city)
                    .font(.largeTitle).bold()

                Text("\(Int(weather.main.temp))°C")
                    .font(.system(size: 50)).bold()

                Text(weather.weather.first?.main ?? "")
                    .font(.title)

                HStack {
                    VStack {
                        Text("Humidity")
                        Text("\(weather.main.humidity)%")
                    }
                    VStack {
                        Text("Wind")
                        Text("\(weather.wind.speed) m/s")
                    }
                    VStack {
                        Text("Pressure")
                        Text("\(weather.main.pressure) hPa")
                    }
                }
                .padding()
            }

            Button("Refresh") {
                vm.loadWeather(for: city)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onAppear { vm.loadWeather(for: city) }
    }
}
