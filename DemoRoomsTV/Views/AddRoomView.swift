import SwiftUI

struct AddRoomView: View {
    @Environment(RoomStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    
    @State private var name: String = ""
    @State private var capacity: Int = 0
    @State private var hasVideo: Bool = false
    @State private var duplicateAlertVisible = false     // ¿se ve el aviso de duplicado?

    // El botón Add solo se activa si el nombre no está en blanco y la capacidad no es 0
    var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && capacity > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Room Details")) {
                    TextField("Name", text: $name)
                    Stepper("Capacity: \(capacity)", value: $capacity, in: 0...50)
                    Toggle("Has Video", isOn: $hasVideo)
                }
            }
            .navigationBarTitle("Add room", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let added = store.intentAddRoom(name: name, capacity: capacity, hasVideo: hasVideo)
                        if added {
                            dismiss()                      // se añadió entonces cerrar
                        } else {
                            duplicateAlertVisible = true   // no se añadió porque era duplicada
                        }
                    }
                    .disabled(!isValid)                    // gris si falta nombre o capacidad
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert(isPresented: $duplicateAlertVisible) {
                Alert(
                    title: Text("Room duplicada"),
                    message: Text("Ya existe una sala con ese nombre y esa capacidad."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}

#Preview {
    AddRoomView().environment(RoomStore())
}


