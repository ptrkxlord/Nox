import SwiftUI
import AppKit

@main
struct NoxApp: App {
    @State private var hasCompletedOnboarding = true // Set to true to bypass Onboarding step during debug/testing
    
    init() {
        // Force true initialization for debug bypass
        _hasCompletedOnboarding = State(initialValue: true)
    }
    
    var body: some Scene {
        WindowGroup {
            if !hasCompletedOnboarding {
                OnboardingView(isCompleted: $hasCompletedOnboarding)
                    .frame(minWidth: 800, minHeight: 500)
            } else {
                NavigationView {
                    List {
                        NavigationLink(destination: DashboardView()) {
                            HStack {
                                Image(systemName: "circle.grid.2x2.fill")
                                Text("DASHBOARD")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: ExchangeView()) {
                            HStack {
                                Image(systemName: "chart.line.uptrend.xyaxis")
                                Text("EXCHANGE")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: SwapView()) {
                            HStack {
                                Image(systemName: "arrow.up.arrow.down")
                                Text("DEX SWAP")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: P2PTradingView()) {
                            HStack {
                                Image(systemName: "arrow.triangle.2.circlepath")
                                Text("P2P DESK")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: DepositWithdrawView()) {
                            HStack {
                                Image(systemName: "creditcard.and.123")
                                Text("P2P BANKING")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: AddressBookView()) {
                            HStack {
                                Image(systemName: "person.crop.circle.badge.checkmark")
                                Text("ADDRESS BOOK")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                        
                        NavigationLink(destination: TransactionHistoryView()) {
                            HStack {
                                Image(systemName: "clock.fill")
                                Text("HISTORY")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                            }
                        }
                        .padding(.vertical, 4)
                    }
                    .listStyle(SidebarListStyle())
                    .frame(minWidth: 160, idealWidth: 180, maxWidth: 220)
                    
                    DashboardView() // Default detail pane
                }
                .frame(minWidth: 1000, minHeight: 650)
                .navigationTitle("NOX CORE")
                .background(VisualEffectView(material: .underWindowBackground, blendingMode: .behindWindow))
            }
        }
    }
}
