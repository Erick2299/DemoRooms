import SwiftUI

// VIEW: la lista de salas (lo primero que cuando abrimos la app).
struct ContentView: View {
    @Environment(RoomStore.self) private var store
    @State private var addIsVisible = false          // ¿se ve?

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.rooms) { room in
                    
                    NavigationLink(destination: RoomDetailView(room: room)) {
                        RoomRowView(room: room)
                    }
                }
                // Deslizar a la izquierda → borrar
                .onDelete { offsets in
                    store.intentDelete(at: offsets)
                }
            }
            .navigationTitle("Rooms")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        addIsVisible = true                                   } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            // Cuando addIsVisible es true → sube el formulario
            .sheet(isPresented: $addIsVisible) {
                AddRoomView()
            }
        }
    }
}

#Preview {
    ContentView().environment(RoomStore())
}




