import SwiftUI
struct ContentView: View {
    @State private var totalAmount: String = ""
    @State private var numberOfPeople: String = "2"
    @State private var splitAmount: Double = 0

    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.green.opacity(0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 30) {
                Text("💰 Loan Split Pro").font(.system(size: 38, weight: .bold)).foregroundColor(.white).padding(.top, 50)
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Total Amount").foregroundColor(.white).font(.headline)
                        TextField("Enter amount", text: $totalAmount).keyboardType(.decimalPad).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Number of People").foregroundColor(.white).font(.headline)
                        TextField("Number", text: $numberOfPeople).keyboardType(.numberPad).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    }
                }.padding(.horizontal)
                Button(action: calculate) {
                    Text("Calculate Split").font(.title2).fontWeight(.semibold).foregroundColor(.white).frame(maxWidth: .infinity).padding().background(Color.orange).cornerRadius(15)
                }.padding(.horizontal)
                if splitAmount > 0 {
                    VStack(spacing: 15) {
                        Text("Each Person Pays").font(.headline).foregroundColor(.white)
                        Text(String(format: "$%.2f", splitAmount)).font(.system(size: 60, weight: .bold)).foregroundColor(.white)
                    }.padding().background(Color.white.opacity(0.2)).cornerRadius(20).padding(.horizontal)
                }
                Spacer()
            }
        }
    }
    func calculate() {
        guard let amount = Double(totalAmount), let people = Int(numberOfPeople), amount > 0, people > 0 else { return }
        splitAmount = amount / Double(people)
    }
}
#Preview { ContentView() }
