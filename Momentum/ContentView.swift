import SwiftUI

struct HabitTab: View {
    @State private var isShowingNewHabitView = false
    @State private var habits: [Habit] = Habit.samples
    
    private var completionProgress: Double {
        guard !habits.isEmpty else { return .zero }
        let total = habits.reduce(0) { $0 + Double($1.progressFraction) }
        return total / Double(habits.count)
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 28) {
                        overviewCard
                        
                        if habits.isEmpty {
                            emptyState
                        } else {
                            LazyVStack(spacing: 20) {
                                ForEach(habits) { habit in
                                    HabitRowView(habit: habit)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 100)
                }
                .background(Color(.secondarySystemBackground))
                
                AddHabitButton {
                    isShowingNewHabitView = true
                }
                .padding()
            }
            .navigationTitle("Momentum")
            .toolbarTitleDisplayMode(.large)
            .sheet(isPresented: $isShowingNewHabitView) {
                NewHabitView(onAddHabit: { title, icon, color in
                    addHabit(title: title, icon: icon, color: color)
                })
            }
            .animation(.easeInOut, value: habits.count)
        }
    }
    
    private func addHabit(title: String, icon: String, color: Color) {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        let newHabit = Habit(title: title, icon: icon, color: color)
        habits.append(newHabit)
    }
    
    private var overviewCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Daily Pulse")
                .font(.system(.title, design: .rounded).weight(.bold))
            Text("Track streaks, celebrate wins, and stay accountable every day.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack(spacing: 18) {
                MetricPill(
                    title: "Habits",
                    value: "\(habits.count)",
                    icon: "square.grid.2x2.fill",
                    tint: .blue
                )
                
                MetricPill(
                    title: "Avg Progress",
                    value: "\(Int(completionProgress * 100))%",
                    icon: "chart.line.uptrend.xyaxis",
                    tint: .green
                )
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(.ultraThinMaterial)
        )
        .overlay(alignment: .topTrailing) {
            Image(systemName: "sparkles")
                .imageScale(.large)
                .foregroundStyle(.yellow)
                .padding()
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "calendar.badge.plus")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(.orange)
            Text("No routines yet")
                .font(.title3.weight(.semibold))
            Text("Kick things off by crafting your first ritual. Small steps build legendary streaks.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .font(.callout)
        }
        .frame(maxWidth: .infinity)
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 20, x: 0, y: 10)
        )
    }
}

private struct MetricPill: View {
    let title: String
    let value: String
    let icon: String
    let tint: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .labelStyle(.titleAndIcon)
                .tint(tint)
            Text(value)
                .font(.system(.title, design: .rounded).weight(.bold))
        }
        .padding(.vertical, 18)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(tint.opacity(0.1))
        )
    }
}

private struct AddHabitButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: "plus")
                    .font(.headline)
                Text("New Habit")
                    .font(.headline)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [.purple, .pink],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            )
            .shadow(color: .pink.opacity(0.4), radius: 10, x: 0, y: 6)
        }
        .accessibilityLabel("Create new habit")
    }
}

struct SettingsTab: View {
    @State private var weekStartsOnSunday = false
    @State private var themeSelection = 0
    @State private var analyticsEnabled = true
    
    let theme = ["System Default", "Light", "Dark"]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    capsuleToggle
                    
                    Button {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    } label: {
                        SettingsTile(
                            title: "System Settings",
                            subtitle: "Privacy, notifications, permissions",
                            systemName: "gearshape.fill",
                            tint: .blue
                        )
                    }
                    .buttonStyle(.plain)
                    
                    SettingsTile(
                        title: "Theme",
                        subtitle: "Customize appearance",
                        systemName: "paintpalette.fill",
                        tint: .purple
                    ) {
                        Picker("", selection: $themeSelection) {
                            ForEach(theme.indices, id: \.self) { index in
                                Text(theme[index])
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    
                    NavigationLink {
                        FaceIDView()
                    } label: {
                        SettingsTile(
                            title: "Face ID & Passcode",
                            subtitle: "Require Face ID to open the app",
                            systemName: "faceid",
                            tint: .green
                        )
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        Text("Archived Habits Screen")
                            .font(.title3)
                            .padding()
                    } label: {
                        SettingsTile(
                            title: "Archived Habits",
                            subtitle: "Bring back routines when ready",
                            systemName: "archivebox.fill",
                            tint: .orange
                        )
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        Text("Import/Export Data")
                            .font(.title3)
                            .padding()
                    } label: {
                        SettingsTile(
                            title: "Data Portability",
                            subtitle: "Import from CSV or export backups",
                            systemName: "arrow.triangle.2.circlepath.doc.on.clipboard",
                            tint: .teal
                        )
                    }
                    .buttonStyle(.plain)
                    
                    SettingsTile(
                        title: "Feedback Hub",
                        subtitle: "Share feedback, rate the app, or spread the word",
                        systemName: "sparkles.rectangle.stack.fill",
                        tint: .pink
                    ) {
                        SettingsActionGrid()
                    }
                    
                    SettingsTile(
                        title: "Privacy & Terms",
                        subtitle: "Read how we protect your data",
                        systemName: "lock.shield.fill",
                        tint: .mint
                    ) {
                        PrivacyLinks()
                    }
                    
                    AnalyticsCard(isOn: $analyticsEnabled)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Control Center")
        }
    }
    
    private var capsuleToggle: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text("Week Layout")
                    .font(.headline)
                Text("Choose the day your planner starts.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Toggle("", isOn: $weekStartsOnSunday)
                .labelsHidden()
                .toggleStyle(.switch)
                .tint(.green)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
        )
    }
}

private struct SettingsTile<Accessory: View>: View {
    let title: String
    let subtitle: String
    let systemName: String
    let tint: Color
    @ViewBuilder var accessory: Accessory
    
    init(
        title: String,
        subtitle: String,
        systemName: String,
        tint: Color,
        @ViewBuilder accessory: () -> Accessory = { EmptyView() }
    ) {
        self.title = title
        self.subtitle = subtitle
        self.systemName = systemName
        self.tint = tint
        self.accessory = accessory()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 16) {
                icon
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            
            accessory
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 12, x: 0, y: 6)
        )
    }
    
    private var icon: some View {
        Image(systemName: systemName)
            .font(.title3.weight(.semibold))
            .frame(width: 44, height: 44)
            .background(tint.opacity(0.15))
            .foregroundStyle(tint)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

private struct SettingsActionGrid: View {
    var body: some View {
        HStack(spacing: 12) {
            RoundedButton(icon: "star.fill", title: "Review") {
                print("Write Review Tapped")
            }
            RoundedButton(icon: "square.and.arrow.up", title: "Share") {
                print("Share Button Tapped")
            }
            RoundedButton(icon: "envelope.badge", title: "Feedback") {
                print("Send Feedback")
            }
        }
    }
    
    private struct RoundedButton: View {
        let icon: String
        let title: String
        let action: () -> Void
        
        var body: some View {
            Button(action: action) {
                VStack(spacing: 8) {
                    Image(systemName: icon)
                        .font(.title3)
                    Text(title)
                        .font(.caption)
                }
                .foregroundStyle(.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color(.secondarySystemBackground))
                )
            }
            .buttonStyle(.plain)
        }
    }
}

private struct PrivacyLinks: View {
    var body: some View {
        VStack(spacing: 12) {
            Button("Privacy Policy") {
                print("Privacy Policy Tapped")
            }
            .buttonStyle(PlainLinkStyle())
            
            Divider()
            
            Button("Terms & Conditions") {
                print("Terms & Conditions tapped")
            }
            .buttonStyle(PlainLinkStyle())
        }
        .font(.callout.weight(.semibold))
    }
}

private struct PlainLinkStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 4)
            .opacity(configuration.isPressed ? 0.5 : 1)
    }
}

private struct AnalyticsCard: View {
    @Binding var isOn: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Analytics")
                        .font(.headline)
                    Text("No personal data is ever shared. Learn more in Privacy Policy.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Toggle("", isOn: $isOn)
                    .labelsHidden()
                    .tint(.blue)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 12, x: 0, y: 6)
        )
    }
}

struct ContentView: View {
    private enum Tab: Hashable {
        case habits, settings
    }
    
    @State private var selectedTab: Tab = .habits

    var body: some View {
        TabView(selection: $selectedTab) {
            HabitTab()
                .tabItem {
                    Image(systemName: "square.grid.2x2")
                    Text("Dashboard")
                }
                .tag(Tab.habits)

            SettingsTab()
                .tabItem {
                    Image(systemName: "slider.horizontal.3")
                    Text("Controls")
                }
                .tag(Tab.settings)
        }
    }
}

#Preview {
    ContentView()
}
