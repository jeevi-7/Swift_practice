import SwiftUI

struct ToggleExample: View {

    @State private var isEnabled = false

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: isEnabled ? "bell.fill" : "bell.slash.fill")
                .font(.system(size: 70))
                .foregroundStyle(isEnabled ? .green : .gray)

            Text("Notification Settings")
                .font(.title)
                .fontWeight(.bold)

            Toggle("Enable Notifications", isOn: $isEnabled)
                .tint(.green)
                .padding()

            Text(isEnabled ? "Notifications Enabled" : "Notifications Disabled")
                .fontWeight(.medium)
                .foregroundStyle(isEnabled ? .green : .red)
        }
        .padding()
    }
}
