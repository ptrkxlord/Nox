import SwiftUI

struct TxRecord: Identifiable {
    let id = UUID()
    let type: String // "OUTGOING" or "INCOMING"
    let amount: String
    let token: String
    let address: String
    let status: String
    let time: String
}

struct TransactionHistoryView: View {
    @State private var records = [
        TxRecord(type: "OUTGOING", amount: "0.2450", token: "ETH", address: "0x71c7...976f", status: "CONFIRMED", time: "14:24:02"),
        TxRecord(type: "INCOMING", amount: "500.00", token: "USDT", address: "EQCD3...1RYc", status: "CONFIRMED", time: "12:11:45"),
        TxRecord(type: "OUTGOING", amount: "15.00", token: "SOL", address: "HN7cA...W32b", status: "PENDING", time: "09:04:10")
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("BLOCKCHAIN TRANSACTION HISTORIES")
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.8))
                .padding(.top)
            
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(records) { tx in
                        HStack(spacing: 18) {
                            // Status Dot
                            Circle()
                                .fill(tx.status == "PENDING" ? Color.white.opacity(0.4) : Color.white)
                                .frame(width: 8, height: 8)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("\(tx.type) \(tx.amount) \(tx.token)")
                                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white)
                                Text("ADDR: \(tx.address)")
                                    .font(.system(size: 10, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.4))
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                Text(tx.status)
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .foregroundColor(tx.status == "PENDING" ? .white.opacity(0.4) : .white)
                                Text(tx.time)
                                    .font(.system(size: 9, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.3))
                            }
                        }
                        .padding()
                        .glassStyle()
                    }
                }
                .padding(.horizontal)
            }
        }
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
