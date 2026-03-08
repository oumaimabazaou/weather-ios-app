import SwiftUI

struct ListVille: View {

    @State private var villes = ["Casablanca", "Rabat", "Marrakech", "Tangier", "Fes"]
    @State private var searchText = ""
    @State private var ouvrirAddCity = false

    var filteredCities: [String] {
        searchText.isEmpty ? villes :
        villes.filter { $0.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(filteredCities, id: \.self) { city in
                    NavigationLink(destination: VilleDetail(city: city)) {
                        CityRow(city: city)
                    }
                }
                .onDelete { index in
                    villes.remove(atOffsets: index)
                }
            }
            .navigationTitle("Weather App")
            .searchable(text: $searchText)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("+") {
                        ouvrirAddCity = true
                    }
                }
            }
            .sheet(isPresented: $ouvrirAddCity) {
                AddCityView(cities: $villes)
            }
        }
    }
}
