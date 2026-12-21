import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \MealEntry.date, order: .reverse) private var entries: [MealEntry]
    @Query private var goals: [DailyGoal]
    @EnvironmentObject private var vm: AppViewModel
    private var goal: DailyGoal { goals.first ?? DailyGoal() }
    private var todayEntries: [MealEntry] { entries.filter { Calendar.current.isDate($0.date, inSameDayAs: vm.selectedDate) } }
    private var totals: NutritionTotals { vm.totals(for: todayEntries) }
    var body: some View { NavigationStack { ScrollView { VStack(alignment: .leading, spacing: 18) {
        HStack { VStack(alignment: .leading) { Text("Bună dimineața").font(.title2.bold()); Text(vm.selectedDate.formatted(.dateTime.weekday(.wide).day().month(.wide))).foregroundStyle(.secondary) }; Spacer(); Image(systemName: "leaf.fill").font(.title2).foregroundStyle(.green) }
        Card { HStack(spacing: 22) { ZStack { Circle().stroke(.indigo.opacity(0.15), lineWidth: 18); Circle().trim(from: 0, to: min(totals.calories / max(goal.calories, 1), 1)).stroke(AngularGradient(colors: [.indigo, .cyan], center: .center), style: StrokeStyle(lineWidth: 18, lineCap: .round)).rotationEffect(.degrees(-90)).animation(.spring, value: totals.calories); VStack { Text("\(Int(max(goal.calories - totals.calories, 0)))").font(.system(size: 31, weight: .bold, design: .rounded)); Text("rămase").font(.caption).foregroundStyle(.secondary) } }.frame(width: 145, height: 145); VStack(alignment: .leading, spacing: 12) { MetricPill(title: "Mâncate", value: "\(Int(totals.calories)) kcal", tint: .indigo); MetricPill(title: "Obiectiv", value: "\(Int(goal.calories)) kcal", tint: .secondary) } } }
        Card { VStack(spacing: 16) { Text("Macronutrienți").font(.headline).frame(maxWidth: .infinity, alignment: .leading); MacroBar(title: "Proteine", value: totals.protein, goal: goal.protein, color: .blue); MacroBar(title: "Carbohidrați", value: totals.carbs, goal: goal.carbs, color: .orange); MacroBar(title: "Grăsimi", value: totals.fat, goal: goal.fat, color: .pink) } }
        Text("Jurnalul zilei").font(.title3.bold()); ForEach(["Mic dejun", "Prânz", "Cină", "Gustări"], id: \.self) { type in MealSection(title: type, entries: todayEntries.filter { $0.mealType == type }) { vm.showAddSheet = true } }
    }.padding() }.navigationTitle("NutriTrack").toolbar { ToolbarItem(placement: .topBarTrailing) { Button { vm.selectedDate = .now } label: { Image(systemName: "calendar") } } }.sheet(isPresented: $vm.showAddSheet) { SearchView() } } }
}

struct MealSection: View { let title: String; let entries: [MealEntry]; let add: () -> Void; var body: some View { Card { VStack(spacing: 11) { HStack { Text(title).font(.headline); Spacer(); Button(action: add) { Image(systemName: "plus.circle.fill").font(.title2) } }; if entries.isEmpty { Text("Nimic adăugat încă").font(.subheadline).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading) } else { ForEach(entries) { e in HStack { VStack(alignment: .leading) { Text(e.name).font(.subheadline.weight(.semibold)); Text("P \(Int(e.protein))g · C \(Int(e.carbs))g · G \(Int(e.fat))g").font(.caption).foregroundStyle(.secondary) }; Spacer(); Text("\(Int(e.calories)) kcal").font(.subheadline.bold()) } } } } } }
