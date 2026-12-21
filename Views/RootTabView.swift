import SwiftUI

struct RootTabView: View {
    @StateObject private var vm = AppViewModel()
    var body: some View { TabView {
        DashboardView().tabItem { Label("Azi", systemImage: "chart.bar.fill") }
        SearchView().tabItem { Label("Adaugă", systemImage: "plus.magnifyingglass") }
        ScannerView().tabItem { Label("Scanare AI", systemImage: "camera.viewfinder") }
        SettingsView().tabItem { Label("Profil", systemImage: "person.crop.circle") }
    }.tint(.indigo).environmentObject(vm) }
}
