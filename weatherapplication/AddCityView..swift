//
//  AddCityView..swift
//  weatherapplication
//
//  Created by SGMA on 4/3/2026.
//
import SwiftUI

struct AddCityView: View {

    @Binding var cities: [String]
    @Environment(\.dismiss) var dismiss
    @State private var newCity = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("City name", text: $newCity)
            }
            .navigationTitle("Add City")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        if !newCity.isEmpty {
                            cities.append(newCity)
                            dismiss()
                        }
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
