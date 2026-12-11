import SwiftUI

/// Shared guidance for caregivers on every supported platform. Digital peak
/// protection is not a calibrated sound-pressure limit at a child's ear.
struct FamilyListeningSection: View {
    var body: some View {
        Section {
            Text("Babies, children and pets may hear high frequencies that you cannot hear.")
                .accessibilityIdentifier("familyHearingGuidance")
            Text("Use the lowest practical volume. Keep speakers away from children and limit listening time. Give pets a quiet place to go.")
                .accessibilityIdentifier("familyListeningGuidance")
            Text("The spectrogram shows the sound the app generates. It cannot measure the volume at your ears.")
            #if os(tvOS)
            Text("Guidance: American Academy of Pediatrics, Preventing Excessive Noise Exposure (2023).")
                .font(AppTypography.footnote)
            #else
            Link("Pediatric listening guidance", destination: URL(string: "https://doi.org/10.1542/peds.2023-063752")!)
            #endif
        } header: {
            Text("Listening guidance").font(AppTypography.heading)
        }
    }
}
