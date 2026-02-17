import SwiftUI
import MapKit

struct EntrenoView: View {
    @State private var isRunning = false
    
    var body: some View {
        VStack {
            HStack(spacing: 20) {
                MetricView(title: "Distancia", value: "0.0 km")
                MetricView(title: "Ritmo", value: "--:--")
            }
            .padding()

            Map()
                .frame(maxHeight: .infinity)
                .cornerRadius(15)
                .padding()
            
            Button(action: {
                self.isRunning.toggle()
            }) {
                Text(isRunning ? "Pausar Entreno" : "Iniciar Entreno")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isRunning ? Color.orange : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(15)
            }
            .padding()
        }
    }
}

// La subvista que faltaba
struct MetricView: View {
    let title: String
    let value: String
    var body: some View {
        VStack {
            Text(title).font(.caption).foregroundColor(.secondary)
            Text(value).font(.title2).bold()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}
