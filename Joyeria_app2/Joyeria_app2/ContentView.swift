//
//  ContentView.swift
//  Joyeria
//
//  Created by Tu Nombre
//  Copyright © 2026 Joyeria App. All rights reserved.
//

import SwiftUI

// MARK: - Modelos de Datos
struct JoyaItem: Identifiable {
    let id = UUID()
    let nombre: String
    let coleccion: String
    let precio: Double
    let descripcion: String
    let imagen: String
    let material: MaterialJoya
    let disponible: Bool
}

enum MaterialJoya: String {
    case oro = "Oro"
    case plata = "Plata"
    case bicolor = "Bicolor"
    case platino = "Platino"
    
    var color: Color {
        switch self {
        case .oro:
            return Color(red: 212/255, green: 175/255, blue: 55/255)
        case .plata:
            return Color(red: 192/255, green: 192/255, blue: 192/255)
        case .bicolor:
            return Color(red: 212/255, green: 175/255, blue: 55/255)
        case .platino:
            return Color(red: 229/255, green: 228/255, blue: 226/255)
        }
    }
}

struct Categoria: Identifiable {
    let id = UUID()
    let nombre: String
    let icono: String
    let color: Color
}

// MARK: - ContentView Principal
struct ContentView: View {
    @State private var selectedTab = 0
    @State private var searchText = ""
    @State private var isSearching = false
    @State private var showCart = false
    
    let categorias: [Categoria] = [
        Categoria(nombre: "Anillos", icono: "circle", color: Color.azulOscuro),
        Categoria(nombre: "Collares", icono: "circle.dotted", color: Color.dorado),
        Categoria(nombre: "Pulseras", icono: "circle.hexagongrid", color: Color.azulRolex),
        Categoria(nombre: "Relojes", icono: "clock", color: Color.azulOscuro),
        Categoria(nombre: "Dijes", icono: "diamond", color: Color.dorado),
        Categoria(nombre: "Pendientes", icono: "ear", color: Color.azulRolex)
    ]
    
    let joyasDestacadas: [JoyaItem] = [
        JoyaItem(
            nombre: "Submariner Date",
            coleccion: "Submariner",
            precio: 9600.00,
            descripcion: "Reloj sumergible profesional con bisel giratorio",
            imagen: "watch_submariner",
            material: .plata,
            disponible: true
        ),
        JoyaItem(
            nombre: "Daytona Cosmograph",
            coleccion: "Daytona",
            precio: 12500.00,
            descripcion: "Cronógrafo de precisión con esfera negra",
            imagen: "watch_daytona",
            material: .oro,
            disponible: true
        ),
        JoyaItem(
            nombre: "Datejust 41",
            coleccion: "Datejust",
            precio: 7500.00,
            descripcion: "Elegancia clásica con fecha instantánea",
            imagen: "watch_datejust",
            material: .bicolor,
            disponible: true
        ),
        JoyaItem(
            nombre: "GMT-Master II",
            coleccion: "GMT-Master",
            precio: 10200.00,
            descripcion: "Doble huso horario con bisel bicolor",
            imagen: "watch_gmt",
            material: .plata,
            disponible: false
        )
    ]
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationView {
                HomeView(
                    categorias: categorias,
                    joyasDestacadas: joyasDestacadas,
                    searchText: $searchText,
                    isSearching: $isSearching
                )
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: {}) {
                            Image(systemName: "line.3.horizontal")
                                .foregroundColor(Color.azulOscuro)
                                .font(.title2)
                        }
                    }
                    
                    ToolbarItem(placement: .principal) {
                        Text("JOYERÍA")
                            .font(.custom("Didot-Bold", size: 24))
                            .foregroundColor(Color.azulOscuro)
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        HStack(spacing: 15) {
                            Button(action: {}) {
                                Image(systemName: "heart")
                                    .foregroundColor(Color.azulOscuro)
                            }
                            
                            Button(action: { showCart.toggle() }) {
                                ZStack(alignment: .topTrailing) {
                                    Image(systemName: "bag")
                                        .foregroundColor(Color.azulOscuro)
                                    
                                    Circle()
                                        .fill(Color.dorado)
                                        .frame(width: 12, height: 12)
                                        .offset(x: 5, y: -5)
                                }
                            }
                        }
                        .font(.title2)
                    }
                }
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Inicio")
            }
            .tag(0)
            
            NavigationView {
                CatalogoView()
                    .navigationTitle("CATÁLOGO")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Image(systemName: "square.grid.2x2.fill")
                Text("Catálogo")
            }
            .tag(1)
            
            NavigationView {
                FavoritosView()
                    .navigationTitle("FAVORITOS")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Image(systemName: "heart.fill")
                Text("Favoritos")
            }
            .tag(2)
            
            NavigationView {
                PerfilView()
                    .navigationTitle("PERFIL")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("Perfil")
            }
            .tag(3)
        }
        .accentColor(Color.azulOscuro)
    }
}

// MARK: - HomeView
struct HomeView: View {
    let categorias: [Categoria]
    let joyasDestacadas: [JoyaItem]
    @Binding var searchText: String
    @Binding var isSearching: Bool
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 25) {
                SearchBar(text: $searchText, isSearching: $isSearching)
                    .padding(.horizontal)
                
                HeroBannerView()
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("CATEGORÍAS")
                        .font(.custom("Didot-Bold", size: 20))
                        .foregroundColor(Color.azulOscuro)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(categorias) { categoria in
                                CategoriaCardView(categoria: categoria)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("DESTACADOS")
                        .font(.custom("Didot-Bold", size: 20))
                        .foregroundColor(Color.azulOscuro)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                        ForEach(joyasDestacadas) { joya in
                            JoyaCard(joya: joya)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .background(Color.blanco)
    }
}

// MARK: - Componentes UI
struct SearchBar: View {
    @Binding var text: String
    @Binding var isSearching: Bool
    
    var body: some View {
        HStack {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(Color.azulOscuro.opacity(0.6))
                
                TextField("Buscar joyas...", text: $text)
                    .font(.custom("Didot", size: 16))
                    .foregroundColor(.black)
                    .onTapGesture {
                        isSearching = true
                    }
                
                if !text.isEmpty {
                    Button(action: { text = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(Color.azulOscuro)
                    }
                }
            }
            .padding(10)
            .background(Color.azulOscuro.opacity(0.1))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.azulOscuro.opacity(0.3), lineWidth: 1)
            )
            
            if isSearching {
                Button("Cancelar") {
                    isSearching = false
                    text = ""
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
                .font(.custom("Didot", size: 16))
                .foregroundColor(Color.azulOscuro)
            }
        }
    }
}

struct HeroBannerView: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.azulOscuro,
                    Color.azulOscuroClaro
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 200)
            .cornerRadius(15)
            
            HStack(spacing: 30) {
                ForEach(0..<3) { i in
                    Image(systemName: "star.fill")
                        .font(.system(size: 40))
                        .foregroundColor(Color.dorado.opacity(0.2))
                        .offset(y: isAnimating ? -10 : 10)
                        .animation(
                            Animation.easeInOut(duration: 2)
                                .repeatForever(autoreverses: true)
                                .delay(Double(i) * 0.3),
                            value: isAnimating
                        )
                }
            }
            .offset(x: 50, y: -30)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("NUEVA COLECCIÓN")
                    .font(.custom("Didot-Bold", size: 28))
                    .foregroundColor(Color.dorado)
                
                Text("Elegancia en azul")
                    .font(.custom("Didot", size: 18))
                    .foregroundColor(.white)
                
                HStack {
                    Text("DESCUBRE")
                        .font(.custom("Didot-Bold", size: 14))
                        .foregroundColor(Color.azulOscuro)
                        .padding(.horizontal, 25)
                        .padding(.vertical, 12)
                        .background(Color.dorado)
                        .cornerRadius(25)
                    
                    Spacer()
                    
                    Circle()
                        .stroke(Color.dorado, lineWidth: 2)
                        .frame(width: 40, height: 40)
                        .overlay(
                            Image(systemName: "arrow.right")
                                .foregroundColor(Color.dorado)
                        )
                }
            }
            .padding(20)
        }
        .padding(.horizontal)
        .shadow(color: Color.azulOscuro.opacity(0.3), radius: 10, x: 0, y: 5)
        .onAppear {
            isAnimating = true
        }
    }
}

struct CategoriaCardView: View {
    let categoria: Categoria
    @State private var isPressed = false
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(categoria.color.opacity(0.15))
                    .frame(width: 80, height: 80)
                    .scaleEffect(isPressed ? 0.9 : 1.0)
                
                Image(systemName: categoria.icono)
                    .font(.system(size: 35))
                    .foregroundColor(categoria.color)
            }
            
            Text(categoria.nombre)
                .font(.custom("Didot", size: 14))
                .foregroundColor(.black)
        }
        .frame(width: 100)
        .padding(.vertical, 5)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .shadow(color: categoria.color.opacity(0.2), radius: 5, x: 0, y: 2)
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onTapGesture {
            withAnimation(.spring()) {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isPressed = false
                }
            }
        }
    }
}

// MARK: - JoyaCard MODIFICADO con imágenes URL
struct JoyaCard: View {
    let joya: JoyaItem
    @State private var isFavorite = false
    
    // URLs de imágenes para cada producto
    var imagenURL: String {
        switch joya.nombre {
        case "Submariner Date":
            return "https://images.unsplash.com/photo-1522312346375-d1a52e2b99b3?w=400"
        case "Daytona Cosmograph":
            return "https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?w=400"
        case "Datejust 41":
            return "https://images.unsplash.com/photo-1509048191080-d2984bad6ae5?w=400"
        case "GMT-Master II":
            return "https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=400"
        default:
            return ""
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                // Imagen desde URL
                AsyncImage(url: URL(string: imagenURL)) { phase in
                    switch phase {
                    case .empty:
                        // Mientras carga
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.1))
                            .frame(height: 150)
                            .overlay(
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: Color.azulOscuro))
                            )
                    
                    case .success(let image):
                        // Imagen cargada correctamente
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 150)
                            .clipped()
                            .cornerRadius(10)
                    
                    case .failure:
                        // Error al cargar - muestra placeholder
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.1))
                            .frame(height: 150)
                            .overlay(
                                VStack(spacing: 8) {
                                    Image(systemName: "photo")
                                        .font(.system(size: 40))
                                        .foregroundColor(Color.azulOscuro.opacity(0.3))
                                    Text("Imagen no disponible")
                                        .font(.custom("Didot", size: 10))
                                        .foregroundColor(.gray)
                                }
                            )
                    
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(height: 150)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.azulOscuro.opacity(0.3), lineWidth: 1)
                )
                
                // Botón de favoritos
                Button(action: { isFavorite.toggle() }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? Color.azulOscuro : Color.gray)
                        .padding(8)
                        .background(Color.white.opacity(0.9))
                        .clipShape(Circle())
                        .shadow(radius: 2)
                }
                .padding(8)
                
                if !joya.disponible {
                    Text("AGOTADO")
                        .font(.custom("Didot", size: 10))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.azulOscuro)
                        .foregroundColor(.white)
                        .cornerRadius(5)
                        .padding(8)
                        .offset(y: 30)
                }
            }
            
            Text(joya.nombre)
                .font(.custom("Didot-Bold", size: 16))
                .foregroundColor(.black)
                .lineLimit(1)
            
            Text(joya.coleccion)
                .font(.custom("Didot", size: 14))
                .foregroundColor(.gray)
            
            HStack {
                Text("$\(joya.precio, specifier: "%.2f")")
                    .font(.custom("Didot-Bold", size: 18))
                    .foregroundColor(Color.azulOscuro)
                
                Spacer()
                
                Circle()
                    .fill(joya.material.color)
                    .frame(width: 20, height: 20)
                    .overlay(
                        Circle()
                            .stroke(Color.azulOscuro, lineWidth: 1)
                    )
            }
        }
        .padding(10)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.azulOscuro.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

// MARK: - Vistas Adicionales
struct CatalogoView: View {

    let productos = [

        (
            "https://images.unsplash.com/photo-1522312346375-d1a52e2b99b3?w=600",
            "Omega Aqua Terra"
        ),

        (
            "https://images.unsplash.com/photo-1547996160-81dfa63595aa?w=600",
            "Rolex GMT-Master"
        ),

        (
            "https://images.unsplash.com/photo-1434056886845-dac89ffe9b56?w=600",
            "Daytona Cosmograph"
        ),

        (
            "https://images.unsplash.com/photo-1612817159949-195b6eb9e31a?w=600",
            "Royal Oak"
        ),

        (
            "https://images.unsplash.com/photo-1509048191080-d2984bad6ae5?w=600",
            "Datejust 41"
        ),

        (
            "https://images.unsplash.com/photo-1617043786394-f977fa12eddf?w=600",
            "Submariner"
        ),

        (
            "https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=600",
            "Seamaster Blue"
        ),

        (
            "https://images.unsplash.com/photo-1619134778706-7015533a6150?w=600",
            "Rolex Explorer"
        ),

        (
            "https://images.unsplash.com/photo-1612817159949-195b6eb9e31a?w=600",
            "Cartier Santos"
        ),

        (
            "https://images.unsplash.com/photo-1614164185128-e4ec99c436d7?w=600",
            "Patek Philippe"
        )
    ]

    let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]

    var body: some View {

        ScrollView {

            LazyVGrid(columns: columns, spacing: 20) {

                ForEach(productos.indices, id: \.self) { index in

                    let producto = productos[index]

                    NavigationLink(destination: Text(producto.1)) {

                        VStack(alignment: .leading, spacing: 10) {

                            AsyncImage(url: URL(string: producto.0)) { phase in

                                switch phase {

                                case .empty:

                                    ZStack {

                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color.gray.opacity(0.1))

                                        ProgressView()
                                    }
                                    .frame(width: 165, height: 150)

                                case .success(let image):

                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 165, height: 150)
                                        .clipped()
                                        .cornerRadius(16)

                                case .failure:

                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.gray.opacity(0.15))
                                        .frame(width: 165, height: 150)
                                        .overlay(
                                            Image(systemName: "photo")
                                                .font(.system(size: 40))
                                                .foregroundColor(.gray)
                                        )

                                @unknown default:
                                    EmptyView()
                                }
                            }

                            VStack(alignment: .leading, spacing: 5) {

                                Text(producto.1)
                                    .font(.custom("Didot-Bold", size: 16))
                                    .foregroundColor(.black)
                                    .lineLimit(1)

                                Text("$\(Double.random(in: 5000...25000), specifier: "%.2f")")
                                    .font(.custom("Didot-Bold", size: 18))
                                    .foregroundColor(Color.azulOscuro)
                            }
                            .padding(.horizontal, 5)
                            .padding(.bottom, 5)
                        }
                        .background(Color.white)
                        .cornerRadius(18)
                        .shadow(
                            color: Color.black.opacity(0.08),
                            radius: 6,
                            x: 0,
                            y: 3
                        )
                    }
                }
            }
            .padding()
        }
        .background(Color.blanco)
    }
}

struct FavoritosView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "heart")
                .font(.system(size: 80))
                .foregroundColor(Color.azulOscuro.opacity(0.3))
            
            Text("No tienes favoritos aún")
                .font(.custom("Didot", size: 18))
                .foregroundColor(.gray)
            
            Text("Explora nuestro catálogo y agrega tus piezas favoritas")
                .font(.custom("Didot", size: 14))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button(action: {}) {
                Text("EXPLORAR CATÁLOGO")
                    .font(.custom("Didot-Bold", size: 16))
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 12)
                    .background(Color.azulOscuro)
                    .cornerRadius(25)
            }
            .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blanco)
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
