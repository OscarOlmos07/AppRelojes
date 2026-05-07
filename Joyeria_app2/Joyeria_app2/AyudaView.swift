//
//  AyudaView.swift
//  Joyeria
//
//

import SwiftUI

struct AyudaView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Centro de Ayuda")
                    .font(.custom("Didot-Bold", size: 24))
                    .foregroundColor(Color.azulOscuro)
                
                Text("Preguntas frecuentes y soporte")
                    .font(.custom("Didot", size: 16))
                    .foregroundColor(.gray)
                
                Button(action: {
                    if let url = URL(string: "mailto:soporte@joyeria.com") {
                        UIApplication.shared.open(url)
                    }
                }) {
                    Text("Contáctanos")
                        .font(.custom("Didot-Bold", size: 16))
                        .foregroundColor(.white)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 12)
                        .background(Color.azulOscuro)
                        .cornerRadius(25)
                }
                .padding(.top)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blanco)
            .navigationTitle("Ayuda")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(Color.azulOscuro)
                    }
                }
            }
        }
    }
}
