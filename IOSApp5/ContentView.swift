import SwiftUI
import UserNotifications

struct ContentView: View {
    @State private var sliderValue: Double = 50
    @State private var isYellow: Bool = false
    @State private var selectedDate = Date()
    @State private var showAlert = false
    
    @State private var selectedCrust = 0
    @State private var selectedSauce = 0
    @State private var selectedTopping = 0
    
    let crusts = ["Thin", "Regular", "Thick"]
    let sauces = ["Tomato", "BBQ", "Pesto"]
    let toppings = ["Veggie", "Hawaiian", "Canadian", "Pepperoni"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 25) {
                    
                    // MARK: SLIDER SECTION
                    GroupBox(label: Label("Age Slider", systemImage: "slider.horizontal.3")) {
                        VStack {
                            Text("Select your age:")
                            Slider(value: $sliderValue, in: 1...100, step: 1)
                            Text("Age: \(Int(sliderValue)) years")
                                .font(.headline)
                        }
                        .padding()
                    }
                    
                    // MARK: TOGGLE SECTION
                    GroupBox(label: Label("Background Toggle", systemImage: "circle.lefthalf.filled")) {
                        VStack {
                            Toggle("Yellow Background", isOn: $isYellow)
                                .padding()
                                .tint(.yellow)
                        }
                        .padding()
                        .background(isYellow ? Color.yellow.opacity(0.3) : Color.white)
                        .animation(.easeInOut, value: isYellow)
                    }
                    
                    // MARK: LOCAL NOTIFICATION SECTION
                    GroupBox(label: Label("Local Notification", systemImage: "bell")) {
                        VStack(spacing: 15) {
                            DatePicker("Select Reminder Time", selection: $selectedDate, displayedComponents: [.date, .hourAndMinute])
                                .labelsHidden()
                                .datePickerStyle(GraphicalDatePickerStyle())
                            
                            Button(action: scheduleNotification) {
                                Label("Set Reminder", systemImage: "alarm")
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.blue)
                        }
                        .padding()
                    }
                    .alert("Notification Scheduled!", isPresented: $showAlert) {
                        Button("OK", role: .cancel) { }
                    }
                    
                    // MARK: MULTI PICKER SECTION
                    GroupBox(label: Label("Pizza Order", systemImage: "takeoutbag.and.cup.and.straw.fill")) {
                        VStack {
                            Text("Choose your pizza:")
                                .font(.headline)
                            
                            HStack {
                                Picker("Crust", selection: $selectedCrust) {
                                    ForEach(0..<crusts.count, id: \.self) { Text(crusts[$0]) }
                                }
                                Picker("Sauce", selection: $selectedSauce) {
                                    ForEach(0..<sauces.count, id: \.self) { Text(sauces[$0]) }
                                }
                                Picker("Topping", selection: $selectedTopping) {
                                    ForEach(0..<toppings.count, id: \.self) { Text(toppings[$0]) }
                                }
                            }
                            .pickerStyle(.wheel)
                            .frame(height: 120)
                            
                            Text("Your pizza: \(crusts[selectedCrust]) crust with \(sauces[selectedSauce]) sauce and \(toppings[selectedTopping]) topping.")
                                .multilineTextAlignment(.center)
                                .padding(.top)
                        }
                        .padding()
                    }
                }
                .padding()
                .navigationTitle("iOSApp5 Features")
            }
        }
    }
    
    // MARK: - Notification Function
    func scheduleNotification() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound]) { granted, error in
            if granted && error == nil {
                let content = UNMutableNotificationContent()
                content.title = "Reminder!"
                content.body = "This is your scheduled notification."
                content.sound = .default
                
                let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(selectedDate.timeIntervalSinceNow, 5), repeats: false)
                let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                
                center.add(request)
                DispatchQueue.main.async { showAlert = true }
            }
        }
    }
}

#Preview {
    ContentView()
}
