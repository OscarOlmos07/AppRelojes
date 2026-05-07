//
//  PerfilCompleto.swift
//  Joyeria
//
//

import SwiftUI

// MARK: - PerfilView MEJORADO (reemplaza tu PerfilView actual)
struct PerfilView: View {
    @State private var isLoggedIn = false
    @State private var userName = "Invitado"
    @State private var userEmail = ""
    @State private var showingLoginView = false
    @State private var showingMisPedidos = false
    @State private var showingDirecciones = false
    @State private var showingMetodosPago = false
    @State private var showingNotificaciones = false
    @State private var showingAyuda = false
    
    var body: some View {
        VStack(spacing: 25) {
            ZStack {
                Circle()
                    .fill(Color.azulOscuro.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Image(systemName: isLoggedIn ? "person.circle.fill" : "person.circle")
                    .font(.system(size: 80))
                    .foregroundColor(Color.azulOscuro)
            }
            
            Text(isLoggedIn ? userName : "Invitado")
                .font(.custom("Didot-Bold", size: 24))
                .foregroundColor(.black)
            
            if isLoggedIn {
                Text(userEmail)
                    .font(.custom("Didot", size: 14))
                    .foregroundColor(.gray)
            }
            
            VStack(spacing: 15) {
                // Mis pedidos
                Button(action: {
                    if isLoggedIn {
                        showingMisPedidos = true
                    } else {
                        showingLoginView = true
                    }
                }) {
                    PerfilOptionRow(icono: "bag", texto: "Mis pedidos")
                }
                .sheet(isPresented: $showingMisPedidos) {
                    MisPedidosView()
                }
                
                // Direcciones
                Button(action: {
                    if isLoggedIn {
                        showingDirecciones = true
                    } else {
                        showingLoginView = true
                    }
                }) {
                    PerfilOptionRow(icono: "location", texto: "Direcciones")
                }
                .sheet(isPresented: $showingDirecciones) {
                    DireccionesView()
                }
                
                // Métodos de pago
                Button(action: {
                    if isLoggedIn {
                        showingMetodosPago = true
                    } else {
                        showingLoginView = true
                    }
                }) {
                    PerfilOptionRow(icono: "creditcard", texto: "Métodos de pago")
                }
                .sheet(isPresented: $showingMetodosPago) {
                    MetodosPagoView()
                }
                
                // Notificaciones
                Button(action: {
                    if isLoggedIn {
                        showingNotificaciones = true
                    } else {
                        showingLoginView = true
                    }
                }) {
                    PerfilOptionRow(icono: "bell", texto: "Notificaciones")
                }
                .sheet(isPresented: $showingNotificaciones) {
                    NotificacionesView()
                }
                
                // Ayuda (siempre accesible)
                Button(action: {
                    showingAyuda = true
                }) {
                    PerfilOptionRow(icono: "questionmark.circle", texto: "Ayuda")
                }
                .sheet(isPresented: $showingAyuda) {
                    AyudaView()
                }
            }
            .padding(.horizontal)
            
            if !isLoggedIn {
                Button(action: {
                    showingLoginView = true
                }) {
                    Text("INICIAR SESIÓN")
                        .font(.custom("Didot-Bold", size: 16))
                        .foregroundColor(.white)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 15)
                        .background(Color.azulOscuro)
                        .cornerRadius(25)
                }
                .padding(.top)
                .sheet(isPresented: $showingLoginView) {
                    LoginView(isLoggedIn: $isLoggedIn, userName: $userName, userEmail: $userEmail)
                }
            } else {
                Button(action: {
                    isLoggedIn = false
                    userName = "Invitado"
                    userEmail = ""
                }) {
                    Text("CERRAR SESIÓN")
                        .font(.custom("Didot-Bold", size: 16))
                        .foregroundColor(.white)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 15)
                        .background(Color.gray)
                        .cornerRadius(25)
                }
                .padding(.top)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blanco)
    }
}

struct PerfilOptionRow: View {
    let icono: String
    let texto: String
    
    var body: some View {
        HStack {
            Image(systemName: icono)
                .foregroundColor(Color.azulOscuro)
                .frame(width: 30)
                .font(.system(size: 20))
            
            Text(texto)
                .font(.custom("Didot", size: 16))
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.system(size: 14))
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .cornerRadius(12)
    }
}
