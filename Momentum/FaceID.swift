import SwiftUI

struct FaceIDView: View {
    @State private var faceIDEnabled = true
    @State private var passcodeDigits = 6
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                statusCard
                actionTiles
                destructiveCard
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Face ID & Passcode")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: faceIDEnabled ? "faceid" : "lock.slash")
                    .font(.largeTitle)
                    .foregroundStyle(faceIDEnabled ? .green : .orange)
                Spacer()
                Toggle("", isOn: $faceIDEnabled)
                    .labelsHidden()
                    .tint(.green)
            }
            
            Text(faceIDEnabled ? "Face ID is active" : "Face ID disabled")
                .font(.headline)
            Text("Use biometrics to unlock your streaks instantly. Switch off to rely solely on passcode.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 12, x: 0, y: 6)
        )
    }
    
    private var actionTiles: some View {
        VStack(spacing: 16) {
            NavigationLink {
                Text("Setup Passcode Screen")
                    .font(.title)
                    .padding()
            } label: {
                FaceRow(
                    title: "Setup Passcode",
                    subtitle: "Create or change your code",
                    systemName: "number.square"
                )
            }
            .buttonStyle(.plain)
            
            Stepper(value: $passcodeDigits, in: 4...8, step: 1) {
                VStack(alignment: .leading) {
                    Text("Digits \(passcodeDigits)")
                        .font(.headline)
                    Text("Choose the length of your passcode")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(Color(.systemBackground))
                    .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
            )
        }
    }
    
    private var destructiveCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Danger Zone")
                .font(.headline)
            Text("If you remove your passcode, your data remains on device but won’t be protected.")
                .font(.footnote)
                .foregroundStyle(.secondary)
            Button(role: .destructive) {
                print("Delete Passcode")
            } label: {
                Label("Delete Passcode", systemImage: "trash")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color.red.opacity(0.15))
                    )
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 12, x: 0, y: 6)
        )
    }
}

private struct FaceRow: View {
    let title: String
    let subtitle: String
    let systemName: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: systemName)
                .font(.title2)
                .frame(width: 48, height: 48)
                .background(Color.blue.opacity(0.15))
                .foregroundStyle(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
        )
    }
}

#Preview {
    NavigationStack {
        FaceIDView()
    }
}
