//
//  CategoriaDetailView.swift
//  Joyeria
//
//

import SwiftUI

struct CategoriaDetailView: View {
    @Environment(\.dismiss) var dismiss
    let categoria: Categoria
    let productos: [JoyaItem]
    
    // Filtrar productos por categoría (por ahora usamos un mapeo simple)
    var productosFiltrados: [JoyaItem] {
        switch categoria.nombre {
        case "Anillos":
            return productos.filter { $0.nombre.contains("Datejust") }
        case "Collares":
            return productos.filter { $0.nombre.contains("Daytona") }
        case "Pulseras":
            return productos.filter { $0.nombre.contains("Submariner") }
        case "Relojes":
            return productos
        case "Dijes":
            return productos.filter { $0.nombre.contains("GMT") }
        case "Pendientes":
            return productos.filter { $0.nombre.contains("Daytona") }
        default:
            return productos
        }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                if productosFiltrados.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "circle.slash")
                            .font(.system(size: 70))
                            .foregroundColor(Color.azulOscuro.opacity(0.3))
                        
                        Text("No hay productos en esta categoría")
                            .font(.custom("Didot", size: 18))
                            .foregroundColor(.gray)
                        
                        Text("Próximamente tendremos más variedad")
                            .font(.custom("Didot", size: 14))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.top, 100)
                } else {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                        ForEach(productosFiltrados) { joya in
                            JoyaCard(joya: joya)
                        }
                    }
                    .padding()
                }
            }
            .background(Color.blanco)
            .navigationTitle(categoria.nombre)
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
