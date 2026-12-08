import SwiftUI

struct TextFieldExample: View {

    @State private var name = ""
    @State private var savedName = ""
    @State private var errorMessage = ""

    var body: some View {
        VStack(spacing: 20) {

            Text("TextField Example")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Enter your name", text: $name)
                .padding()
                .frame(width: 250)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.blue, lineWidth: 2)
                )

            Text(errorMessage)
                .foregroundStyle(.red)
                .font(.caption)

            Button("Save") {
                if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    errorMessage = "Name is required"
                } else if !name.allSatisfy({ $0.isLetter || $0 == " " }) {
                    errorMessage = "Only letters are allowed"
                } else {
                    savedName = name
                    errorMessage = ""
                    name = ""
                }
            }
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .cornerRadius(10)

            Text(savedName)
                .font(.title)
                .foregroundStyle(.green)
        }
    }
}
