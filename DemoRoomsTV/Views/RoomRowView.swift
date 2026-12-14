import SwiftUI

struct RoomRowView: View {
    let room:Room
    var body: some View {
        HStack {
            Image(systemName: "photo")
                .resizable()
                .scaledToFit()                                  // NUEVO: no deforma el icono
                .padding(12)                                    // NUEVO: aire dentro del cuadro
                .frame(width: 64, height: 64)
                .background(Color.gray.opacity(0.15))           // NUEVO: fondo suave
                .clipShape(RoundedRectangle(cornerRadius: 10))  // NUEVO: reemplaza a .cornerRadius(3.0)
                .foregroundStyle(.secondary)                    // NUEVO
            VStack(alignment: .leading) {
                Text(room.name)
                    .font(.headline)                            // NUEVO: nombre en negrita
                Text("\(room.capacity) people")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)                // NUEVO: texto en gris
            }
            Spacer()
            if room.hasVideo {                                  // NUEVO: bloque completo
                Image(systemName: "video.fill")
                    .foregroundStyle(.secondary)
            }
            if room.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
            }
        }
    }
}

#Preview {
    RoomRowView(room: RoomStore.testData[0])
}

