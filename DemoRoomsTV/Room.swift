import Foundation


// Identifiable porque cada sala tiene un id único (lo necesitan List y ForEach).
struct Room: Identifiable {
    var id = UUID()
    var name: String
    var capacity: Int
    var hasVideo = false
    var isFavorite = false
}

