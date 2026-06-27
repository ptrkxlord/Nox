import SwiftUI

struct Contact: Identifiable {
    let id = UUID()
    let alias: String
    let chain: String
    let address: String
}

struct AddressBookView: View {
    @State private var contacts: [Contact] = [
        Contact(alias: "My Cold Wallet", chain: "Ethereum", address: "0x39F...92F1"),
        Contact(alias: "Exchange Escrow", chain: "TON", address: "EQA...31aB"),
        Contact(alias: "P2P Partner (Ivan)", chain: "Solana", address: "Hn7...24bc")
    ]
    @State private var newAlias = ""
    @State private var newChain = "Ethereum"
    @State private var newAddress = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text(LocaleManager.shared.translate("SECURE CONTACTS LEDGER"))
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.8))
                .padding(.top)
            
            // Add contact card
            VStack(alignment: .leading, spacing: 12) {
                Text(LocaleManager.shared.translate("ADD NEW TRUSTED RECEIVER"))
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.4))
                
                HStack(spacing: 12) {
                    MacTextField(text: $newAlias)
                        .frame(height: 30)
                        .background(Color.white.opacity(0.04))
                        .cornerRadius(4)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.1), lineWidth: 1))
                    
                    Picker("Chain", selection: $newChain) {
                        Text("Ethereum").tag("Ethereum")
                        Text("TON").tag("TON")
                        Text("Solana").tag("Solana")
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                
                MacTextField(text: $newAddress)
                    .frame(height: 30)
                    .background(Color.white.opacity(0.04))
                    .cornerRadius(4)
                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.1), lineWidth: 1))
                
                Button(action: {
                    guard !newAlias.isEmpty, !newAddress.isEmpty else { return }
                    contacts.append(Contact(alias: newAlias, chain: newChain, address: newAddress))
                    newAlias = ""
                    newAddress = ""
                }) {
                    Text(LocaleManager.shared.translate("LOCK CONTACT ENTRY"))
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.white)
                        .cornerRadius(6)
                }
                .buttonStyle(PlainButtonStyle())
            }
            .padding()
            .glassStyle()
            
            // Contacts List
            List {
                ForEach(contacts) { contact in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(contact.alias.uppercased())
                                .font(.system(size: 13, weight: .bold, design: .monospaced))
                                .foregroundColor(.white)
                            Text("\(contact.chain): \(contact.address)")
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.white.opacity(0.4))
                        }
                        Spacer()
                        
                        Image(systemName: "lock.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.3))
                    }
                    .padding(.vertical, 8)
                    .glassStyle()
                }
            }
            .listStyle(PlainListStyle())
        }
        .padding()
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
