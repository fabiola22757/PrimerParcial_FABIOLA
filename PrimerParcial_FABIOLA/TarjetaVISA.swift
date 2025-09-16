//
//  TarjetaVISA.swift
//  PrimerParcial_FABIOLA
//
//  Created by win603 on 15/09/25.
//

import SwiftUI

struct TarjetaVISA: View {
    @State var pressed: Bool = false
    var color: Color = .blue
    var institucion: String = "MercadoPago"
    var logo: String = "mp"
    var numero: String = "2222 5678 9012 3456"
    var nombre: String = "Juanito Pérez López"
    
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .frame(width: 350, height: 200)
            .foregroundStyle(color)
            .overlay{
                VStack{
                    HStack{
                        Text(institucion)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 20, weight: .semibold))
                            .frame(width:150, height: 30)
                            //.padding(.leading)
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
                            .lineLimit(1)
                            .padding(.leading)
                        Spacer()
                    }.padding(.bottom, 15)
                    
                    HStack{
                        Text(nombre)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 18))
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
                            .fill(Color.black)
                            .frame(width: 40, height: 40)
                            .overlay{
                                Text("VISA")
                                    .font(.system(size: 14, weight: .semibold))
                                    .italic()
                                    .foregroundStyle(.white)
                            }
                    }
                }.padding()
                
            }.rotationEffect(pressed ? .degrees(180) : .degrees(0))
            .frame(width: 400)
    }
}

#Preview {
    TarjetaVISA()
}
