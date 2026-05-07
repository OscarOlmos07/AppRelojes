//
//  NotificacionesView.swift
//  Joyeria
//
//

import SwiftUI

struct NotificacionesView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Notificaciones")
                    .font(.custom("Didot-Bold", size: 24))
                    .foregroundColor(Color.azulOscuro)
                
                Text("Aquí verás tus alertas")
                    .font(.custom("Didot", size: 16))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blanco)
            .navigationTitle("Notificaciones")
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
