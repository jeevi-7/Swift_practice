import SwiftUI

struct ButtonExample: View {

    @State private var count = 0

    var body: some View {
        VStack(spacing: 20) {

            Text("Button Example")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Count: \(count)")
                .font(.title)

            Button("Increment") {
                count += 1
            }
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .cornerRadius(10)

            Button("Reset") {
                count = 0
            }
            .padding()
            .background(.red)
            .foregroundStyle(.white)
            .cornerRadius(10)
        }
    }
}
