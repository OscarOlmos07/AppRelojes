//
//  MetodosPagoView.swift
//  Joyeria
//
//

import SwiftUI

struct MetodosPagoView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Métodos de Pago")
                    .font(.custom("Didot-Bold", size: 24))
                    .foregroundColor(Color.azulOscuro)
                
                Text("Aquí gestionarás tus tarjetas")
                    .font(.custom("Didot", size: 16))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blanco)
            .navigationTitle("Métodos de Pago")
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
