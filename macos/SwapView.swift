import SwiftUI

struct SwapView: View {
    @State private var fromAmount = ""
    @State private var toAmount = ""
    @State private var fromAsset = "USDT"
    @State private var toAsset = "BTC"
    
    let rate = 0.00001027 // Mocked USDT -> BTC rate
    
    var body: some View {
        VStack(spacing: 24) {
            Text(LocaleManager.shared.translate("DEX SWAP"))
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.8))
                .padding(.top)
            
            // From Input Card
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(LocaleManager.shared.translate("FROM"))
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(.white.opacity(0.4))
                    Spacer()
                    Text("BAL: 12,450.00")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(.white.opacity(0.4))
                }
                
                HStack {
                    MacTextField(text: Binding(
                        get: { fromAmount },
                        set: { val in
                            fromAmount = val
                            if let numeric = Double(val) {
                                toAmount = String(format: "%.6f", numeric * rate)
                            } else {
                                toAmount = ""
                            }
                        }
                    ))
                    .frame(height: 35)
                    
                    Text(fromAsset)
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                }
            }
            .padding()
            .glassStyle()
            
            // Swap indicator
            Image(systemName: "arrow.up.arrow.down")
                .font(.title2)
                .foregroundColor(.white.opacity(0.6))
            
            // To Input Card
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(LocaleManager.shared.translate("TO (ESTIMATED)"))
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(.white.opacity(0.4))
                    Spacer()
                    Text("BAL: 0.1450")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(.white.opacity(0.4))
                }
                
                HStack {
                    Text(toAmount.isEmpty ? "0.00" : toAmount)
                        .font(.system(size: 24, weight: .bold, design: .monospaced))
                        .foregroundColor(toAmount.isEmpty ? .white.opacity(0.3) : .white)
                    
                    Spacer()
                    
                    Text(toAsset)
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                }
            }
            .padding()
            .glassStyle()
            
            // Details
            VStack(spacing: 8) {
                HStack {
                    Text(LocaleManager.shared.translate("ROUTING FEE"))
                        .font(.system(size: 9, design: .monospaced))
                    Spacer()
                    Text("0.2% (NOX DEX AGGREGATOR)")
                }
                HStack {
                    Text(LocaleManager.shared.translate("ESTIMATED SLIPPAGE"))
                        .font(.system(size: 9, design: .monospaced))
                    Spacer()
                    Text("< 0.05%")
                }
            }
            .foregroundColor(.white.opacity(0.4))
            .padding(.horizontal)
            
            // Action
            Button(action: {
                // Execute swap signature locally
            }) {
                Text(LocaleManager.shared.translate("EXECUTE SWAP CONTRACT"))
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.white)
                    .cornerRadius(8)
            }
            .buttonStyle(PlainButtonStyle())
            
            Spacer()
        }
        .padding()
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
