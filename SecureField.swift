import SwiftUI

struct SecureFieldExample: View {

    @State private var password = ""
    @State private var message = ""
    @State private var isValid = false

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "lock.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue)

            Text("Password Validation")
                .font(.title)
                .fontWeight(.bold)

            SecureField("Enter password", text: $password)
                .padding()
                .frame(width: 250)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.blue, lineWidth: 2)
                )

            Button("Validate") {
                isValid = password.count >= 8

                if password.isEmpty {
                    message = "Password is required"
                } else if !isValid {
                    message = "Minimum 8 characters required"
                } else {
                    message = "Valid password"
                }
            }
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .cornerRadius(10)

            Text(message)
                .foregroundStyle(isValid ? .green : .red)
        }
    }
}
