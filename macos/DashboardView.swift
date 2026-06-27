import SwiftUI

struct CustomTokenPrice: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let price: Double
    let change24h: Double
    let type: String
}

struct DashboardView: View {
    @State private var balance: Double = 31450.72
    @State private var isHoveringSend = false
    @State private var isHoveringReceive = false
    @State private var timeString = ""
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    @State private var tokenPrices = [
        CustomTokenPrice(name: "Bitcoin", symbol: "BTC", price: 97410.50, change24h: 4.82, type: "btc"),
        CustomTokenPrice(name: "Ethereum", symbol: "ETH", price: 3680.15, change24h: -0.92, type: "eth"),
        CustomTokenPrice(name: "Solana", symbol: "SOL", price: 154.20, change24h: 11.25, type: "sol"),
        CustomTokenPrice(name: "TON Coin", symbol: "TON", price: 7.42, change24h: 14.80, type: "ton"),
        CustomTokenPrice(name: "BNB Chain", symbol: "BNB", price: 582.40, change24h: 2.15, type: "bnb"),
        CustomTokenPrice(name: "TRON", symbol: "TRX", price: 0.125, change24h: 0.45, type: "trx")
    ]
    
    var body: some View {
        HSplitView {
            // Main Glass Section
            VStack(alignment: .leading, spacing: 25) {
                // Header Bar with Clock & Status
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("NOX WALLET DESKTOP")
                            .font(.system(size: 11, weight: .semibold, design: .monospaced))
                            .foregroundColor(.gray)
                        Text(timeString)
                            .font(.system(size: 13, weight: .regular, design: .monospaced))
                            .foregroundColor(.white.opacity(0.8))
                            .onReceive(timer) { _ in
                                let formatter = DateFormatter()
                                formatter.dateFormat = "HH:mm:ss EEE"
                                self.timeString = formatter.string(from: Date())
                            }
                    }
                    Spacer()
                    HStack(spacing: 8) {
                        Circle().fill(Color.white.opacity(0.8)).frame(width: 6, height: 6)
                        Text(LocaleManager.shared.translate("SECURE PIPELINE"))
                            .font(.system(size: 10, weight: .semibold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(20)
                }
                .padding([.horizontal, .top])
                
                // Portfolio glass card
                VStack(alignment: .leading, spacing: 8) {
                    Text(LocaleManager.shared.translate("PORTFOLIO VALUATION"))
                        .font(.system(size: 11, weight: .medium, design: .monospaced))
                        .foregroundColor(.white.opacity(0.4))
                    Text("$\(balance, specifier: "%.2f")")
                        .font(.system(size: 44, weight: .thin, design: .rounded))
                        .foregroundColor(.white)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.up.right")
                        Text("+1,240.50 (3.92% 24h)")
                    }
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color.white.opacity(0.8))
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassStyle()
                .padding(.horizontal)
                
                // Market list
                VStack(alignment: .leading, spacing: 15) {
                    Text(LocaleManager.shared.translate("LIVE FEED (24H)"))
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.5))
                        .padding(.horizontal)
                    
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(tokenPrices) { token in
                                HStack(spacing: 16) {
                                    // High quality vector icons from AssetIconProvider
                                    AssetIconProvider.drawLogo(for: token.symbol)
                                    
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(token.name.uppercased())
                                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                                            .foregroundColor(.white)
                                        Text(token.symbol)
                                            .font(.system(size: 11, design: .monospaced))
                                            .foregroundColor(.white.opacity(0.4))
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 2) {
                                        Text("$\(token.price, specifier: "%.2f")")
                                            .font(.system(size: 14, weight: .semibold, design: .monospaced))
                                            .foregroundColor(.white)
                                        Text("\(token.change24h > 0 ? "+" : "")\(token.change24h, specifier: "%.2f")%")
                                            .font(.system(size: 11, design: .monospaced))
                                            .foregroundColor(token.change24h > 0 ? .white : .white.opacity(0.4))
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .glassStyle()
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .frame(minWidth: 460, maxWidth: .infinity)
            
            // Side panel (Glass Action panel)
            VStack(spacing: 24) {
                Text("Escrow Pipeline")
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                    .padding(.top, 24)
                
                VStack(spacing: 12) {
                    // Send Button
                    Button(action: {}) {
                        Text(LocaleManager.shared.translate("DEPOSIT"))
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundColor(isHoveringSend ? .black : .white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(isHoveringSend ? Color.white : Color.white.opacity(0.08))
                            .cornerRadius(8)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.2), lineWidth: 1))
                            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHoveringSend)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .onHover { hovering in isHoveringSend = hovering }
                    
                    // Receive Button
                    Button(action: {}) {
                        Text(LocaleManager.shared.translate("WITHDRAW"))
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundColor(isHoveringReceive ? .black : .white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(isHoveringReceive ? Color.white : Color.white.opacity(0.08))
                            .cornerRadius(8)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.2), lineWidth: 1))
                            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHoveringReceive)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .onHover { hovering in isHoveringReceive = hovering }
                }
                
                Spacer()
                
                // Network pipeline information
                VStack(alignment: .leading, spacing: 10) {
                    Text(LocaleManager.shared.translate("ACTIVE NETWORKS"))
                        .font(.system(size: 9, weight: .semibold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.3))
                    
                    ForEach(["ETHEREUM MAINNET", "SOLANA MAINNET", "TON HIGHLOAD"], id: \.self) { net in
                        HStack(spacing: 8) {
                            Circle().fill(Color.white.opacity(0.7)).frame(width: 5, height: 5)
                            Text(net)
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassStyle()
            }
            .padding()
            .frame(width: 260)
        }
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
