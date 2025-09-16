//
//  ContentView.swift
//  PrimerParcial_FABIOLA
//
//  Created by win603 on 15/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            //Encabezado
            Text("Tarjetas de crédito")
                .font(.title)
            //Scrollview de tarjetas
            ScrollView(.vertical, showsIndicators: true){
                VStack(spacing: -10){
                    Tarjeta()
                    TarjetaVISA()
                    Tarjeta(color: .green, institucion: "Stori", logo: "stori2", numero: "4242 4242 4242 4242", nombre: "Yahir Salazar Ortiz")
                    Tarjeta(color: .purple, institucion: "NU", logo: "nu", numero: "7182 1234 5678 9012", nombre: "Pedro Salas Ortiz")
                    Tarjeta(color: .black, institucion: "HeyBanco", logo: "hey", numero: "8492 3456 7890 1234", nombre: "Marcelo Neri Ortiz")
                }
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
