import SwiftUI

struct CategoriaCardContentView: View {
    let categoria: Categoria
    @State private var isPressed = false
    @State private var showingDetail = false
    
    var body: some View {
        Button(action: {
            withAnimation(.spring()) {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isPressed = false
                    showingDetail = true
                }
            }
        }) {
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
        }
        .buttonStyle(PlainButtonStyle())
    }
}
