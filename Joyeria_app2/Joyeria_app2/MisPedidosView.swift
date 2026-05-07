//
//  MisPedidosView.swift
//  Joyeria
//
//

import SwiftUI

struct MisPedidosView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Mis Pedidos")
                    .font(.custom("Didot-Bold", size: 24))
                    .foregroundColor(Color.azulOscuro)
                
                Text("Aquí aparecerán tus compras")
                    .font(.custom("Didot", size: 16))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blanco)
            .navigationTitle("Mis Pedidos")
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
