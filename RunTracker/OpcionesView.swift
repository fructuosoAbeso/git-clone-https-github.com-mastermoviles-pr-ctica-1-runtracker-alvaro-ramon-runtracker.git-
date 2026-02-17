
import SwiftUI

struct OpcionesView: View {
    @State private var autoPause = false
    @State private var gpsPrecision = "Óptima"
    let precisiones = ["Baja", "Media", "Óptima"]

    var body: some View {
        List {
            Section(header: Text("GPS")) {
                Picker("Precisión", selection: $gpsPrecision) {
                    ForEach(precisiones, id: \.self) { Text($0) }
                }
            }
            
            Section(header: Text("Sensores")) {
                Toggle("Auto-pausa", isOn: $autoPause)
            }
        }
        .navigationTitle("Ajustes")
    }
}
