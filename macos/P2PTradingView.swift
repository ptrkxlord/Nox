import SwiftUI

struct CustomP2POrder: Identifiable {
    let id = UUID()
    let type: String // "BUY" or "SELL"
    let partner: String
    let rate: Double
    let volume: String
    let gateway: String
    let description: String
}

struct P2PTradingView: View {
    @State private var activeTab = "BUY"
    @State private var hoveredOrderId: UUID? = nil
    
    // User Creation State
    @State private var showAdCreator = false
    @State private var adType = "BUY"
    @State private var adTitle = ""
    @State private var adRate = ""
    @State private var adVolume = ""
    @State private var adGateway = "TINKOFF"
    @State private var adDescription = ""
    
    @State private var tradingDeskOrders = [
        CustomP2POrder(type: "SELL", partner: "NoxEscrowCore", rate: 96.10, volume: "10,000 USDT", gateway: "TINKOFF", description: "Быстрая сделка, Tinkoff/Sberbank"),
        CustomP2POrder(type: "SELL", partner: "AlphaNode", rate: 96.45, volume: "4,500 USDT", gateway: "SBERBANK", description: "Только Сбербанк, перевод по СБП"),
        CustomP2POrder(type: "BUY", partner: "BetaDealer", rate: 95.80, volume: "1,200 USDT", gateway: "TINKOFF", description: "Куплю USDT быстро"),
        CustomP2POrder(type: "BUY", partner: "P2PExpert", rate: 95.50, volume: "8,900 USDT", gateway: "SBP", description: "Любые банки Украины и РФ")
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            // Header Segment Control
            HStack {
                Text(LocaleManager.shared.translate("P2P TRANSACTION DESK"))
                    .font(.system(size: 13, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.8))
                
                Spacer()
                
                Button(action: { showAdCreator.toggle() }) {
                    Label(
                        LocaleManager.shared.translate("CREATE P2P ADVERTISMENT"),
                        systemImage: "plus.circle.fill"
                    )
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                }
                .buttonStyle(.bordered)
                
                Spacer().frame(width: 20)
                
                HStack(spacing: 4) {
                    Button(action: { activeTab = "BUY" }) {
                        Text(LocaleManager.shared.translate("BUY LIST"))
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(activeTab == "BUY" ? Color.white : Color.clear)
                            .foregroundColor(activeTab == "BUY" ? Color.black : Color.white)
                            .cornerRadius(4)
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    Button(action: { activeTab = "SELL" }) {
                        Text(LocaleManager.shared.translate("SELL LIST"))
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(activeTab == "SELL" ? Color.white : Color.clear)
                            .foregroundColor(activeTab == "SELL" ? Color.black : Color.white)
                            .cornerRadius(4)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(3)
                .background(Color.white.opacity(0.06))
                .cornerRadius(6)
            }
            .padding([.horizontal, .top])
            
            if showAdCreator {
                // Ad Creation Form
                VStack(alignment: .leading, spacing: 12) {
                    Text(LocaleManager.shared.translate("CREATE P2P ADVERTISMENT"))
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)
                    
                    HStack(spacing: 12) {
                        Picker("Type", selection: $adType) {
                            Text("BUY").tag("BUY")
                            Text("SELL").tag("SELL")
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .frame(width: 140)
                        
                        Picker("Gateway", selection: $adGateway) {
                            Text("TINKOFF").tag("TINKOFF")
                            Text("SBERBANK").tag("SBERBANK")
                            Text("SBP").tag("SBP")
                            Text("MONOBANK").tag("MONOBANK")
                            Text("PRIVATBANK").tag("PRIVATBANK")
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    
                    HStack(spacing: 12) {
                        VStack(alignment: .leading) {
                            Text(LocaleManager.shared.translate("AD TITLE"))
                                .font(.system(size: 9, design: .monospaced)).foregroundColor(.gray)
                            MacTextField(text: $adTitle)
                                .frame(height: 28)
                                .background(Color.white.opacity(0.04))
                                .cornerRadius(4)
                        }
                        VStack(alignment: .leading) {
                            Text("RATE (RUB)")
                                .font(.system(size: 9, design: .monospaced)).foregroundColor(.gray)
                            MacTextField(text: $adRate)
                                .frame(height: 28)
                                .background(Color.white.opacity(0.04))
                                .cornerRadius(4)
                        }
                        VStack(alignment: .leading) {
                            Text("VOLUME (USDT)")
                                .font(.system(size: 9, design: .monospaced)).foregroundColor(.gray)
                            MacTextField(text: $adVolume)
                                .frame(height: 28)
                                .background(Color.white.opacity(0.04))
                                .cornerRadius(4)
                        }
                    }
                    
                    VStack(alignment: .leading) {
                        Text(LocaleManager.shared.translate("DESCRIPTION"))
                            .font(.system(size: 9, design: .monospaced)).foregroundColor(.gray)
                        MacTextField(text: $adDescription)
                            .frame(height: 28)
                            .background(Color.white.opacity(0.04))
                            .cornerRadius(4)
                    }
                    
                    Button(action: {
                        guard let rateDouble = Double(adRate), !adTitle.isEmpty else { return }
                        let newOrder = CustomP2POrder(
                            type: adType,
                            partner: adTitle,
                            rate: rateDouble,
                            volume: adVolume.isEmpty ? "0 USDT" : "\(adVolume) USDT",
                            gateway: adGateway,
                            description: adDescription
                        )
                        tradingDeskOrders.insert(newOrder, at: 0)
                        showAdCreator = false
                        // Reset forms
                        adTitle = ""
                        adRate = ""
                        adVolume = ""
                        adDescription = ""
                    }) {
                        Text(LocaleManager.shared.translate("PUBLISH P2P OFFER"))
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(.black)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.white)
                            .cornerRadius(6)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding()
                .glassStyle()
                .padding(.horizontal)
            }
            
            // Order rows
            ScrollView {
                VStack(spacing: 12) {
                    let matchingOrders = tradingDeskOrders.filter { $0.type == (activeTab == "BUY" ? "SELL" : "BUY") }
                    
                    ForEach(matchingOrders) { order in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 18) {
                                // User Info block
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(order.partner.uppercased())
                                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                                        .foregroundColor(.white)
                                    Text(order.gateway)
                                        .font(.system(size: 10, design: .monospaced))
                                        .foregroundColor(.white.opacity(0.4))
                                }
                                
                                Spacer()
                                
                                // Prices & rate metrics
                                VStack(alignment: .trailing, spacing: 4) {
                                    Text("\(order.rate, specifier: "%.2f") RUB")
                                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                                        .foregroundColor(.white)
                                    Text("VOL: \(order.volume)")
                                        .font(.system(size: 10, design: .monospaced))
                                        .foregroundColor(.white.opacity(0.4))
                                }
                                
                                // Action Button
                                Button(action: {
                                    // Escrow locking trigger
                                }) {
                                    Text(activeTab == "BUY" ? LocaleManager.shared.translate("LOCK BUY") : LocaleManager.shared.translate("LOCK SELL"))
                                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                                        .foregroundColor(hoveredOrderId == order.id ? .black : .white)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(hoveredOrderId == order.id ? Color.white : Color.white.opacity(0.06))
                                        .cornerRadius(6)
                                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.2), lineWidth: 1))
                                        .animation(.easeOut(duration: 0.15), value: hoveredOrderId)
                                }
                                .buttonStyle(PlainButtonStyle())
                                .onHover { hovering in
                                    if hovering {
                                        hoveredOrderId = order.id
                                    } else {
                                        if hoveredOrderId == order.id {
                                            hoveredOrderId = nil
                                        }
                                    }
                                }
                            }
                            
                            if !order.description.isEmpty {
                                Text(order.description)
                                    .font(.system(size: 11, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.5))
                                    .padding(.top, 4)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .glassStyle()
                    }
                }
                .padding(.horizontal)
            }
            
            // ESCROW Status Box
            HStack(spacing: 12) {
                Image(systemName: "checkmark.shield.fill")
                    .foregroundColor(.white.opacity(0.7))
                Text(LocaleManager.shared.translate("MUTUAL ESCROW: ENABLED. BOTH DEPOSIT CHANNELS OPERATE VIA LOCAL CRITICAL SECTION SIGNATURES."))
                    .font(.system(size: 9, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                Spacer()
            }
            .padding()
            .glassStyle()
            .padding([.horizontal, .bottom])
        }
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
