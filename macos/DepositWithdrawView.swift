import SwiftUI

struct DepositWithdrawView: View {
    @State private var mode = "DEPOSIT" // DEPOSIT or WITHDRAW
    @State private var amount = ""
    @State private var selectedBank = "MONOBANK"
    @State private var selectedChain = "TON"
    
    let banks = ["MONOBANK", "PRIVATBANK", "REVOLUT"]
    let chains = [
        ("TON", "0.01 TON ($0.07)"),
        ("ETHEREUM", "0.0015 ETH ($5.20)"),
        ("SOLANA", "0.00005 SOL ($0.01)"),
        ("TRON", "15 TRX ($1.80)")
    ]
    
    var body: some View {
        VStack(spacing: 24) {
            Picker("Mode", selection: $mode) {
                Text("DEPOSIT METHOD").tag("DEPOSIT")
                Text("WITHDRAW METHOD").tag("WITHDRAW")
            }
            .pickerStyle(.segmented)
            
            // Banking gateway selector
            VStack(alignment: .leading, spacing: 10) {
                Text("LOCAL BANK GATEWAY (P2P)")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                
                HStack(spacing: 12) {
                    ForEach(banks, id: \.self) { bank in
                        Button(action: { selectedBank = bank }) {
                            Text(bank)
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 10)
                                .background(selectedBank == bank ? Color.white : Color.white.opacity(0.06))
                                .foregroundColor(selectedBank == bank ? Color.black : Color.white)
                                .cornerRadius(6)
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.2), lineWidth: 1))
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
            .padding()
            .glassStyle()
            
            // Multi-Network Outflow Select
            VStack(alignment: .leading, spacing: 12) {
                Text("BLOCKCHAIN NETWORK & OUTFLOW GAS FEE")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                
                ForEach(chains, id: \.0) { chain, fee in
                    Button(action: { selectedChain = chain }) {
                        HStack {
                            Text(chain)
                                .font(.system(size: 12, weight: .bold, design: .monospaced))
                            Spacer()
                            Text("GAS: \(fee)")
                                .font(.system(size: 11, design: .monospaced))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .padding()
                        .background(selectedChain == chain ? Color.white.opacity(0.08) : Color.clear)
                        .cornerRadius(6)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(selectedChain == chain ? Color.white : Color.white.opacity(0.1), lineWidth: 1))
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
            .glassStyle()
            
            // Input field
            VStack(alignment: .leading, spacing: 8) {
                Text("AMOUNT")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                TextField("0.00", text: $amount)
                    .font(.system(size: 20, weight: .bold, design: .monospaced))
                    .textFieldStyle(PlainTextFieldStyle())
                    .foregroundColor(.white)
            }
            .padding()
            .glassStyle()
            
            // Trigger
            Button(action: {}) {
                Text(mode == "DEPOSIT" ? "INITIATE DIRECT P2P DEPOSIT" : "INITIATE P2P WITHDRAWAL")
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
