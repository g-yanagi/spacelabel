import SwiftUI

struct SettingsView: View {
    @ObservedObject var store: SpaceNameStore
    @State private var currentSpace: Int? = SpaceDetector.currentSpaceNumber()
    private let maxSpaces = 16

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let current = currentSpace {
                HStack {
                    Text("Current:")
                        .foregroundColor(.secondary)
                    Text(store.name(for: current))
                        .fontWeight(.semibold)
                }
                .padding(.bottom, 4)
            }

            Divider()

            Text("Space Names")
                .font(.headline)

            ScrollView {
                VStack(spacing: 8) {
                    ForEach(1...maxSpaces, id: \.self) { number in
                        HStack {
                            Text("\(number).")
                                .foregroundColor(.secondary)
                                .frame(width: 30, alignment: .trailing)
                                .lineLimit(1)
                                .fixedSize()
                            TextField(
                                "Space \(number)",
                                text: binding(for: number)
                            )
                            .textFieldStyle(.roundedBorder)
                            .lineLimit(1)
                            .truncationMode(.tail)
                        }
                    }
                }
            }
            .frame(maxHeight: 300)

            Divider()

            HStack {
                Spacer()
                Button("Quit") {
                    NSApplication.shared.terminate(nil)
                }
            }
        }
        .padding()
        .frame(width: 320)
        .onReceive(NotificationCenter.default.publisher(for: NSWorkspace.activeSpaceDidChangeNotification)) { _ in
            currentSpace = SpaceDetector.currentSpaceNumber()
        }
    }

    private func binding(for spaceNumber: Int) -> Binding<String> {
        Binding(
            get: { store.names[spaceNumber] ?? "" },
            set: { newValue in
                if newValue.isEmpty {
                    store.names.removeValue(forKey: spaceNumber)
                } else {
                    store.setName(newValue, for: spaceNumber)
                }
            }
        )
    }
}
