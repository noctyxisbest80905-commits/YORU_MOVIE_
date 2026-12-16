import SwiftUI

// This shell intentionally has no provider connection until the Rust safety gate
// is independently implemented and verified for every response and playback path.
struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("YOUR NEXT STORY").font(.caption.weight(.semibold)).tracking(2).foregroundStyle(.purple)
                Text("A little escape.\nA great story.").font(.largeTitle.bold())
                Text("The iOS catalog is not connected yet. Safety verification must be completed before titles can appear.")
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding(24)
            .navigationTitle("Yoru")
        }
        .preferredColorScheme(.dark)
    }
}
