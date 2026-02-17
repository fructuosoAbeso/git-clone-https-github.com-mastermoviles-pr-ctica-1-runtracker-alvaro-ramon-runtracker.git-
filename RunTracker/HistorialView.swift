//
//  HistorialView.swift
//  RunTracker
//
//  Created by Fructuoso on 17/2/26.
//

import SwiftUI

struct HistorialView: View {
    // Ejemplo de datos, luego vendrán de UserDefaults
    let entrenos = ["12/02/2026 - 5km", "15/02/2026 - 8km"]

    var body: some View {
        NavigationView {
            List(entrenos, id: \.self) { entreno in
                Text(entreno)
            }
            .navigationTitle("Mis Carreras")
        }
    }
}
