//
//  PerfilView.swift
//  RunTracker
//
//  Created by Fructuoso on 17/2/26.
//

import SwiftUI

struct PerfilView: View {
    @State private var nombre = ""
    @State private var peso = ""
    @State private var seleccionSexo = "Hombre" 
    let opcionesSexo = ["Hombre", "Mujer", "Otro"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Información Personal")) {
                    TextField("Nombre", text: $nombre)
                    
                    // 3. El Picker corregido
                    Picker("Sexo", selection: $seleccionSexo) {
                        ForEach(opcionesSexo, id: \.self) { sexo in
                            Text(sexo).tag(sexo)
                        }
                    }
                    
                    TextField("Peso (kg)", text: $peso)
                        .keyboardType(.decimalPad)
                }
            }
            .navigationTitle("Mi Perfil")
        }
    }
}
