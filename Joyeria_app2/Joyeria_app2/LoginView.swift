//
//  LoginView.swift
//  Joyeria
//
//

import SwiftUI

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @Binding var userName: String
    @Binding var userEmail: String
    @Environment(\.dismiss) var dismiss
    
    @State private var email = ""
    @State private var password = ""
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var isLoading = false
    
    let validEmail = "usuario@joyeria.com"
    let validPassword = "123456"
    
    var body: some View {
        VStack(spacing: 25) {
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(Color.azulOscuro.opacity(0.6))
                }
            }
            .padding(.horizontal)
            .padding(.top, 20)
            
            Spacer()
            
            ZStack {
                Circle()
                    .fill(Color.azulOscuro.opacity(0.1))
                    .frame(width: 100, height: 100)
                
                Image(systemName: "crown.fill")
                    .font(.system(size: 50))
                    .foregroundColor(Color.dorado)
            }
            
            Text("Bienvenido de vuelta")
                .font(.custom("Didot-Bold", size: 28))
                .foregroundColor(Color.azulOscuro)
            
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Correo electrónico")
                        .font(.custom("Didot", size: 14))
                        .foregroundColor(.gray)
                    
                    TextField("correo@ejemplo.com", text: $email)
                        .font(.custom("Didot", size: 16))
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Contraseña")
                        .font(.custom("Didot", size: 14))
                        .foregroundColor(.gray)
                    
                    SecureField("••••••••", text: $password)
                        .font(.custom("Didot", size: 16))
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                }
                
                Button(action: login) {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.azulOscuro)
                            .cornerRadius(25)
                    } else {
                        Text("INICIAR SESIÓN")
                            .font(.custom("Didot-Bold", size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.azulOscuro)
                            .cornerRadius(25)
                    }
                }
                .disabled(isLoading)
            }
            .padding(.horizontal, 30)
            
            Text("Demo: usuario@joyeria.com / 123456")
                .font(.custom("Didot", size: 12))
                .foregroundColor(.gray)
                .padding(.bottom, 20)
        }
        .background(Color.blanco)
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        }
    }
    
    private func login() {
        guard !email.isEmpty, !password.isEmpty else {
            alertMessage = "Por favor ingresa tu correo y contraseña"
            showAlert = true
            return
        }
        
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            
            if email == validEmail && password == validPassword {
                userEmail = email
                userName = email.components(separatedBy: "@").first ?? "Usuario"
                isLoggedIn = true
                dismiss()
            } else {
                alertMessage = "Correo o contraseña incorrectos"
                showAlert = true
            }
        }
    }
}
