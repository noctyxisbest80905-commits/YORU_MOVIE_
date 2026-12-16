import AVFoundation

// Prototype only: no externally supplied URL can reach AVPlayer in this build.
// Replace the inaccessible constructor and add a verified-release capability
// only after native safety and provider integration have been reviewed.
@MainActor
final class PlaybackController: ObservableObject {
    let player = AVPlayer()
    func stop() { player.pause(); player.replaceCurrentItem(with: nil) }
}
