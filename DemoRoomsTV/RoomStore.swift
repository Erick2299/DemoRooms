import SwiftUI
import Observation

// VIEWMODEL: guarda la lista de salas y las acciones que las vistas pueden pedir.
// @Observable → avisa a las vistas cuando cambia algo.

@Observable
class RoomStore {

    
    static let testData = [
        Room(name: "ObservationDeck", capacity: 6, hasVideo: true, isFavorite: true),
        Room(name: "ExecutiveSuite", capacity: 8, hasVideo: false),
        Room(name: "CharterJet", capacity: 16, hasVideo: true),
        Room(name: "Durgeon", capacity: 10, hasVideo: true),
        Room(name: "Panorama", capacity: 12, hasVideo: false),
        Room(name: "OceanFront", capacity: 8, hasVideo: false),
        Room(name: "RainbowRoom", capacity: 10, hasVideo: true)
    ]

    
    private(set) var rooms: [Room] = RoomStore.testData

    // Existe?
    func isDuplicate(name: String, capacity: Int) -> Bool {
        let cleanName = name.trimmingCharacters(in: .whitespaces).lowercased()
        return rooms.contains(where: { room in
            room.name.lowercased() == cleanName && room.capacity == capacity
        })
    }

    // ── INTENT FUNCTIONS ──

    // FAVORITA
    func intentToggleFavorite(_ room: Room) {
        if let index = rooms.firstIndex(where: { $0.id == room.id }) {
            rooms[index].isFavorite.toggle()
        }
    }

    // BORRAR
    func intentDelete(at offsets: IndexSet) {
        rooms.remove(atOffsets: offsets)
    }

    // AÑADIR
    
    @discardableResult
    func intentAddRoom(name: String, capacity: Int, hasVideo: Bool) -> Bool {
        let cleanName = name.trimmingCharacters(in: .whitespaces)   // quita espacios

        // Regla 1: ni nombre en blanco ni capacidad 0
        guard !cleanName.isEmpty, capacity > 0 else { return false }

        // Regla 2: no duplicados (mismo nombre y misma capacidad)
        guard !isDuplicate(name: cleanName, capacity: capacity) else { return false }

        rooms.append(Room(name: cleanName, capacity: capacity, hasVideo: hasVideo))
        return true
    }
}


