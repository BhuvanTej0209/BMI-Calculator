import SwiftUI

enum UnitSystem: String, CaseIterable, Identifiable {
    case metric = "Metric"
    case imperial = "Imperial"
    var id: String { rawValue }
}

struct BMIResult {
    let value: Double

    var category: String {
        switch value {
        case ..<18.5: return "Underweight"
        case ..<25: return "Normal weight"
        case ..<30: return "Overweight"
        default: return "Obese"
        }
    }

    var color: Color {
        switch value {
        case ..<18.5: return .blue
        case ..<25: return .green
        case ..<30: return .orange
        default: return .red
        }
    }
}

struct ContentView: View {
    @State private var units: UnitSystem = .metric
    @State private var height = ""      // cm, or feet when imperial
    @State private var heightInches = "" // imperial only
    @State private var weight = ""      // kg or lb
    @FocusState private var focused: Bool

    private func number(_ s: String) -> Double? {
        Double(s.replacingOccurrences(of: ",", with: "."))
    }

    private var result: BMIResult? {
        guard let w = number(weight), w > 0 else { return nil }
        let bmi: Double
        switch units {
        case .metric:
            guard let cm = number(height), cm > 0 else { return nil }
            let m = cm / 100
            bmi = w / (m * m)
        case .imperial:
            let ft = number(height) ?? 0
            let inch = number(heightInches) ?? 0
            let totalInches = ft * 12 + inch
            guard totalInches > 0 else { return nil }
            bmi = 703 * w / (totalInches * totalInches)
        }
        guard bmi.isFinite, bmi < 200 else { return nil }
        // Round first so the category always matches the number shown on screen.
        return BMIResult(value: (bmi * 10).rounded() / 10)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Units", selection: $units) {
                        ForEach(UnitSystem.allCases) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .onChange(of: units) {
                        height = ""; heightInches = ""; weight = ""
                    }
                }

                Section("Height") {
                    if units == .metric {
                        field("Height", text: $height, unit: "cm")
                    } else {
                        field("Feet", text: $height, unit: "ft")
                        field("Inches", text: $heightInches, unit: "in")
                    }
                }

                Section("Weight") {
                    field("Weight", text: $weight, unit: units == .metric ? "kg" : "lb")
                }

                Section("Your BMI") {
                    if let result {
                        VStack(spacing: 8) {
                            Text(result.value, format: .number.precision(.fractionLength(1)))
                                .font(.system(size: 56, weight: .bold, design: .rounded))
                                .foregroundStyle(result.color)
                                .accessibilityIdentifier("bmiValue")
                            Text(result.category)
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(result.color)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                    } else {
                        Text("Enter your height and weight")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Categories") {
                    row("Underweight", "below 18.5", .blue)
                    row("Normal weight", "18.5 – 24.9", .green)
                    row("Overweight", "25 – 29.9", .orange)
                    row("Obese", "30 and above", .red)
                }
            }
            .navigationTitle("BMI Calculator")
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { focused = false }
                }
            }
        }
    }

    private func field(_ title: String, text: Binding<String>, unit: String) -> some View {
        HStack {
            TextField(title, text: text)
                .keyboardType(.decimalPad)
                .focused($focused)
            Text(unit).foregroundStyle(.secondary)
        }
    }

    private func row(_ name: String, _ range: String, _ color: Color) -> some View {
        HStack {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(name)
            Spacer()
            Text(range).foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
