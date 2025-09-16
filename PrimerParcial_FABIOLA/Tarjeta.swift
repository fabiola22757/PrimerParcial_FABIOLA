//
//  Tarjeta.swift
//  PrimerParcial_FABIOLA
//
//  Created by win603 on 15/09/25.
//

import SwiftUI

struct Tarjeta: View {
    @State var pressed: Bool = false
    var color: Color = .red
    var institucion: String = "Banamex"
    var logo: String = "bnmx"
    var numero: String = "1234 5678 9012 3456"
    var nombre: String = "Fabiola Juárez Flores"
    
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .frame(width: 350, height: 200)
            .foregroundStyle(color)
            .overlay{
                VStack (alignment: .leading){
                    HStack(){
                        Text(institucion)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 20, weight: .semibold))
                            .frame(width:150, height: 30)
                        Image(logo)
                            .resizable()
                            .padding(.trailing)
                            .frame(width: 50, height: 30)
                        Spacer()
                        Image("less02")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 30)
                    }.padding(.top, 10)
                    
                    HStack{
                        Text(numero)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 22))
                            .padding(.leading)
                        Spacer()
                    }.padding(.bottom, 15)
                    
                    HStack{
                        Text(nombre)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 18))
                            .lineLimit(1)
                            .padding(.leading)
                        Spacer()
                    }.padding(.bottom, 20)
                    
                    HStack{
                        Button(action: {
                            withAnimation(){
                                self.pressed.toggle()
                            }
                        }){
                            Image(systemName: "lock")
                                .foregroundStyle(Color.white)
                                .font(.system(size: 18, weight: .semibold))
                                .padding([.leading, .trailing], 10)
                        }
                        Text("Bloquear")
                            .foregroundStyle(.white)
                        Spacer()
                        Circle()
                            .fill(Color.orange)
                            .stroke(.white, lineWidth: 2)
                            .frame(width: 30, height: 30)
                            .overlay{
                                Circle()
                                    .fill(Color.blue)
                                    .stroke(.white, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                                    .offset(x: -20, y: 0)
                            }
                    }
                }.padding()
                
            }.rotationEffect(pressed ? .degrees(180) : .degrees(0))
            .frame(width: 400)
    }
}

#Preview {
    Tarjeta()
}
