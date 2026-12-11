import SwiftUI

struct PrivacyView: View {
    let audio: AudioService
    @Environment(\.dismiss) private var dismiss
    @AppStorage(AnimationLevel.preferenceKey) private var animationLevel = AnimationLevel.initialPreference()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    VolumeOffsetControl(audio: audio)
                } footer: {
                    Text("Use the volume buttons on your device for everyday listening.")
                        .font(AppTypography.footnote)
                }
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Audio")
                        Picker("Audio", selection: Binding(get: { audio.stereoEnabled }, set: { audio.setStereoEnabled($0) })) {
                            Text("Mono").tag(false)
                            Text("Stereo").tag(true)
                        }
                        .pickerStyle(.segmented)
                        .labelsHidden()
                        .accessibilityIdentifier("audioModePicker")
                    }
                } footer: {
                    Text("Stereo plays a different signal in each ear.")
                        .font(AppTypography.footnote)
                }
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Animations")
                        Picker("Animations", selection: $animationLevel) {
                            ForEach(AnimationLevel.allCases) { level in
                                Text(level.title).tag(level)
                            }
                        }
                        .pickerStyle(.segmented)
                        .labelsHidden()
                        .accessibilityIdentifier("animationLevelPicker")
                    }
                } footer: {
                    Text("Low shows still artwork. Med adds motion, High adds ribbons, and Max shows the sound spectrum.")
                        .font(AppTypography.footnote)
                }
                Section {
                    HStack {
                        Label("Audio output", systemImage: "airplay.audio")
                        Spacer()
                        AudioOutputPicker().frame(width: 52, height: 44)
                            .accessibilityLabel("Choose audio output")
                    }
                }
                Section {
                    NavigationLink {
                        List {
                            Section("Playback") {
                                Text("Use Low, Mid, and High to shape the sound. Start in the middle, then tap a smaller or larger dot. The hollow circle turns a band off. Your mix is saved on this device.")
                                Text("Sound continues with the screen locked. Calls and other apps can interrupt it. If headphones disconnect, sound may play through the speaker.")
                            }
                            NavigationLink("Widgets & shortcuts") { SystemControlsGuide() }
                                .accessibilityIdentifier("systemControlsGuide")
                            FamilyListeningSection()
                            Section("Privacy and support") {
                                Text("Sound is generated on this device. EverNoise works offline and does not collect personal data.")
                                Link("Privacy policy", destination: URL(string: "https://niemo.io/evernoise/privacy.html")!)
                                Link("Get support", destination: URL(string: "https://niemo.io/evernoise/")!)
                            }
                        }
                        .navigationTitle("Help")
                    } label: {
                        Label("Help", systemImage: "questionmark.circle")
                    }
                    .accessibilityIdentifier("settingsHelp")
                }
                Section { Text("Version \(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0") · Made by Eric Niemeyer") }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) { Text("Settings").font(AppTypography.heading) }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }.font(AppTypography.heading)
                }
            }
        }
        .font(AppTypography.body)
        .preferredColorScheme(.dark)
    }
}
