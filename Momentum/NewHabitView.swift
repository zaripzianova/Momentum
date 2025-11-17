import SwiftUI

struct NewHabitView: View {
    @Environment(\.dismiss) private var dismiss
    
    private let onAddHabit: (String, String, Color) -> Void
    
    // MARK: State Variables
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var startDate: Date = Date()
    @State private var interval: String = "Daily"
    @State private var selectedDays: [DayOfWeek] = []
    @State private var reminderTime: Date = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date()) ?? Date()
    @State private var selectedColor: Color = .green
    @State private var icon: String = "#"
    
    let themes: [Color] = [.green, .brown, Color(.darkGray), .purple, .red, .pink, .blue, .teal, .orange]
    let iconOptions: [String] = ["🔥", "📚", "🧘", "🏃‍♂️", "💧", "🌱", "💤", "☀️", "🎧", "🧠"]
    
    // MARK: - DayOfWeek Enum and Data
    enum DayOfWeek: String, CaseIterable, Identifiable {
        case mon, tue, wed, thu, fri, sat, sun
        var id: String { self.rawValue }
        var shortName: String {
            switch self {
            case .mon: return "Mon"
            case .tue: return "Tue"
            case .wed: return "Wed"
            case .thu: return "Thu"
            case .fri: return "Fri"
            case .sat: return "Sat"
            case .sun: return "Sun"
            }
        }
    }
    
    private var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    private var canAddHabit: Bool {
        !trimmedTitle.isEmpty
    }
    
    private var shouldShowTimePicker: Bool {
        !selectedDays.isEmpty
    }
    
    init(onAddHabit: @escaping (String, String, Color) -> Void = { _, _, _ in }) {
        self.onAddHabit = onAddHabit
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    SectionCard(title: "Details", subtitle: "Name the ritual and set a start date") {
                        VStack(spacing: 16) {
                            TextField("Title", text: $title)
                                .textFieldStyle(.roundedBorder)
                            TextField("Description", text: $description, axis: .vertical)
                                .textFieldStyle(.roundedBorder)
                            
                            HStack {
                                Label("Starts", systemImage: "calendar")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Spacer()
                                DatePicker("", selection: $startDate, displayedComponents: .date)
                                    .labelsHidden()
                            }
                        }
                    }
                    
                    SectionCard(title: "Cadence", subtitle: "Pick how often it should repeat") {
                        Picker("Interval", selection: $interval) {
                            Text("Daily").tag("Daily")
                            Text("Weekly").tag("Weekly")
                            Text("Monthly").tag("Monthly")
                        }
                        .pickerStyle(.segmented)
                    }
                    
                    SectionCard(title: "Reminder", subtitle: "Choose the days we should nudge you") {
                        FlowLayout(items: DayOfWeek.allCases, spacing: 8) { day in
                            DayButton(
                                day: day,
                                isSelected: selectedDays.contains(day),
                                action: { toggleDay(day) }
                            )
                        }
                        
                        if shouldShowTimePicker {
                            Divider()
                                .padding(.vertical, 4)
                            
                            HStack {
                                Label("Reminder time", systemImage: "alarm")
                                    .font(.subheadline)
                                Spacer()
                                DatePicker("", selection: $reminderTime, displayedComponents: .hourAndMinute)
                                    .labelsHidden()
                                    .labelsHidden()
                            }
                        } else {
                            Text("Select at least one day to enable reminders.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    SectionCard(title: "Style", subtitle: "Make it feel personal") {
                        Text("Accent color")
                            .font(.subheadline.weight(.semibold))
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 14) {
                                ForEach(themes, id: \.self) { color in
                                    ColorCircle(color: color, isSelected: color == selectedColor)
                                        .onTapGesture {
                                            selectedColor = color
                                        }
                                }
                            }
                        }
                        
                        Divider()
                            .padding(.vertical, 8)
                        
                        Text("Icon")
                            .font(.subheadline.weight(.semibold))
                        
                        Menu {
                            ForEach(iconOptions, id: \.self) { option in
                                Button(option) {
                                    icon = option
                                }
                            }
                        } label: {
                            HStack {
                                Text(icon)
                                    .font(.title3)
                                    .frame(width: 44, height: 44)
                                    .background(Color(.secondarySystemBackground))
                                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundStyle(.secondary)
                            }
                            .contentShape(Rectangle())
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Design Habit")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        onAddHabit(trimmedTitle, icon, selectedColor)
                        dismiss()
                    }
                    .disabled(!canAddHabit)
                    .bold()
                }
            }
        }
    }
    
    // MARK: - Helper Functions
    func toggleDay(_ day: DayOfWeek) {
        if selectedDays.contains(day) {
            selectedDays.removeAll { $0 == day }
        } else {
            selectedDays.append(day)
        }
    }
}

struct DayButton: View {
    let day: NewHabitView.DayOfWeek
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isSelected ? Color.white : Color.secondary)
                Text(day.shortName)
                    .font(.caption.weight(.semibold))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(isSelected ? Color.blue : Color(.secondarySystemBackground))
            .foregroundColor(isSelected ? .white : .primary)
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(day.shortName)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

struct ColorCircle: View {
    let color: Color
    let isSelected: Bool
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color)
                .frame(width: 44, height: 44)
            if isSelected {
                Circle()
                    .stroke(Color.white, lineWidth: 3)
                    .frame(width: 54, height: 54)
                    .shadow(color: color.opacity(0.7), radius: 8, x: 0, y: 2)
            }
        }
        .animation(.spring(response: 0.3), value: isSelected)
    }
}

// MARK: - Shared Components

private struct SectionCard<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content
    
    init(title: String, subtitle: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.subtitle = subtitle
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            content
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

private struct FlowLayout<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let items: Data
    let spacing: CGFloat
    let content: (Data.Element) -> Content
    
    init(items: Data, spacing: CGFloat = 8, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.items = items
        self.spacing = spacing
        self.content = content
    }
    
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 80), spacing: spacing)], spacing: spacing) {
            ForEach(items, id: \.self) { item in
                content(item)
            }
        }
    }
}

#Preview {
    NewHabitView()
}
