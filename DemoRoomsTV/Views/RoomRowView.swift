import SwiftUI

struct RoomRowView: View {
    let room:Room
    var body: some View {
        HStack {
            Image(systemName: "photo")
                .resizable()
                .frame(width: 64, height: 64)
                .cornerRadius(3.0)
            VStack(alignment: .leading) {
                Text(room.name)
                Text("\(room.capacity) people").font(.subheadline)
            }
            Spacer()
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

