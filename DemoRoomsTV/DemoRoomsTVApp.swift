import SwiftUI

// APP: Con esto creaamos el Store UNA vez y lo inyecta para todas las vistas.
@main
struct DemoRoomsTVApp: App {
    @State private var store = RoomStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
            .environment(store)
            .tint(.indigo)        // NUEVO
        }
    }
}
