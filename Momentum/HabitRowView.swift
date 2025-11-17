import SwiftUI

struct HabitRowView: View {
    let habit: Habit
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            header
            HabitDotGrid(
                color: habit.color,
                totalDots: habit.targetDays,
                completedDots: habit.completedDays
            )
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(gradientBackground)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: habit.color.opacity(0.15), radius: 16, x: 0, y: 8)
    }
    
    private var header: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Label(habit.title, systemImage: "flame.fill")
                    .labelStyle(.titleOnly)
                    .font(.system(.title3, design: .rounded).weight(.bold))
                    .foregroundStyle(.white)
                Text("\(habit.completedDays) / \(habit.targetDays) days")
                    .font(.caption)
                    .foregroundStyle(Color.white.opacity(0.7))
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                Text(habit.icon)
                    .font(.largeTitle)
                    .accessibilityHidden(true)
                ProgressView(value: habit.progressFraction) {
                    Text("Completion")
                } currentValueLabel: {
                    Text("\(Int(habit.progressFraction * 100))%")
                }
                .progressViewStyle(.linear)
                .tint(.white)
                .scaleEffect(x: 1, y: 1.5, anchor: .center)
                .frame(width: 120)
                .accessibilityLabel("Completion")
                .accessibilityValue("\(Int(habit.progressFraction * 100)) percent")
            }
        }
    }
    
    private var gradientBackground: some View {
        LinearGradient(
            colors: [
                habit.color.opacity(0.85),
                habit.color.opacity(0.5)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

struct HabitDotGrid: View {
    let color: Color
    let totalDots: Int
    let completedDots: Int
    
    private var clampedCompletedDots: Int {
        min(max(completedDots, .zero), totalDots)
    }
    
    private var columns: [GridItem] {
        Array(repeating: .init(.flexible(), spacing: 6), count: 12)
    }
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 6) {
            ForEach(0..<totalDots, id: \.self) { index in
                Circle()
                    .fill(index < clampedCompletedDots ? Color.white.opacity(0.9) : Color.white.opacity(0.25))
                    .frame(width: 8, height: 8)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.15), lineWidth: 0.5)
                    )
            }
        }
        .animation(.easeInOut(duration: 0.25), value: clampedCompletedDots)
    }
}
