import SwiftUI

// VIEW: el detalle de UNA sala.
struct RoomDetailView: View {
    @Environment(RoomStore.self) private var store
    let room: Room                                   

    
    var current: Room {
        store.rooms.first(where: { $0.id == room.id }) ?? room
    }

    var body: some View {
        VStack {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text("\(current.capacity) people")
                .font(.title2)
            if current.hasVideo {
                Image(systemName: "video.fill")
                    .font(.title)
                    .padding(.all)
            }
            Button(action: {
                store.intentToggleFavorite(room)     // marcar / desmarcar favorita
            }) {
                HStack {
                    Image(systemName: current.isFavorite ? "star.fill" : "star")
                        .foregroundColor(current.isFavorite ? .yellow : .gray)
                    Text(current.isFavorite ? "Unmark as Favorite" : "Mark as Favorite")
                        .font(.headline)
                }
            }
            .padding()
        }
        .navigationTitle("\(current.name)")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RoomDetailView(room: RoomStore.testData[0])
    }
    .environment(RoomStore())                         // ahora la vista usa el Store
}


