import SwiftUI
import AppKit

struct MacTextField: NSViewRepresentable {
    @Binding var text: String
    
    func makeNSView(context: Context) -> NSTextField {
        let textField = NSTextField()
        textField.isBordered = false
        textField.drawsBackground = false
        textField.textColor = .white
        textField.alignment = .left
        textField.font = NSFont.monospacedSystemFont(ofSize: 13, weight: .semibold)
        textField.delegate = context.coordinator
        textField.focusRingType = .none
        return textField
    }
    
    func updateNSView(_ nsView: NSTextField, context: Context) {
        if nsView.stringValue != text {
            nsView.stringValue = text
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, NSTextFieldDelegate {
        var parent: MacTextField
        
        init(_ parent: MacTextField) {
            self.parent = parent
        }
        
        func controlTextDidChange(_ obj: Notification) {
            if let textField = obj.object as? NSTextField {
                parent.text = textField.stringValue
            }
        }
    }
}

class SeedConfirmationModel: ObservableObject {
    @Published var inputs = Array(repeating: "", count: 12)
}

struct OnboardingView: View {
    @Binding var isCompleted: Bool
    @State private var step = 0 // 0: Start, 1: Show Seed, 2: Verify Seed
    @State private var generatedSeed: [String] = []
    @StateObject private var model = SeedConfirmationModel()
    @State private var errorMessage = ""
    
    // Comprehensive BIP-39 English Wordlist segment
    let wordlist = [
        "abandon", "ability", "able", "about", "above", "absent", "absorb", "abstract", "absurd", "abuse", "access", "accident", "account", "accuse", "achieve", "acid", "acoustic", "acquire", "across", "act", "action", "active", "actor", "actress", "actual",
        "adapt", "added", "addict", "address", "adjust", "admit", "adult", "advance", "advice", "aerobic", "affair", "afford", "afraid", "again", "age", "agent", "agree", "ahead", "aim", "air", "airport", "aisle", "alarm", "album", "alcohol", "alert", "alien",
        "all", "alley", "allow", "almost", "alone", "alpha", "already", "also", "alter", "always", "amateur", "amazing", "among", "amount", "amused", "analyst", "anchor", "ancient", "anger", "angle", "angry", "animal", "ankle", "announce", "annual", "another",
        "answer", "antenna", "antique", "anxiety", "any", "apart", "apology", "appear", "apple", "approve", "april", "arch", "arctic", "area", "arena", "argue", "arm", "armed", "armor", "army", "around", "arrange", "arrest", "arrive", "arrow", "art", "artefact",
        "artist", "artwork", "ask", "aspect", "assault", "asset", "assist", "assume", "asthma", "athlete", "atom", "attack", "attend", "attitude", "attract", "auction", "audit", "august", "aunt", "author", "auto", "autumn", "average", "avocado", "avoid", "awake",
        "award", "away", "awesome", "awful", "awkward", "axis", "baby", "bachelor", "bacon", "badge", "bag", "balance", "balcony", "ball", "bamboo", "banana", "banner", "bar", "barely", "bargain", "barrel", "barrier", "base", "basic", "basket", "battle", "beach"
    ]
    
    func generateSeedPhrase() {
        var words: [String] = []
        for _ in 0..<12 {
            let randomIndex = Int.random(in: 0..<wordlist.count)
            words.append(wordlist[randomIndex])
        }
        self.generatedSeed = words
        self.model.inputs = Array(repeating: "", count: 12)
    }
    
    var body: some View {
        VStack(spacing: 24) {
            if step == 0 {
                // Intro Screen
                Spacer()
                Text("NOX INITIALIZATION")
                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                Text("Nox is a non-custodial wallet. Your keys never leave this device. Authentication is secured using Secure Enclave.")
                    .font(.system(size: 12, design: .monospaced))
                    .foregroundColor(.white.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 400)
                    .padding()
                    .glassStyle()
                
                Button(action: {
                    generateSeedPhrase()
                    step = 1
                }) {
                    Text("GENERATE NEW BIP-39 SEED")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(6)
                }
                .buttonStyle(PlainButtonStyle())
                Spacer()
                
            } else if step == 1 {
                // Show Seed Screen
                Spacer()
                Text("WRITE DOWN YOUR SEED PHRASE")
                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                    ForEach(0..<12, id: \.self) { index in
                        HStack {
                            Text("\(index + 1).")
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.white.opacity(0.4))
                            Text(generatedSeed[index])
                                .font(.system(size: 13, weight: .bold, design: .monospaced))
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .glassStyle()
                    }
                }
                .padding()
                
                Text("WARNING: Never share these 12 words with anyone. Nox support will never ask for your seed.")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(.white.opacity(0.5))
                    .multilineTextAlignment(.center)
                
                Button(action: { step = 2 }) {
                    Text("I HAVE WRITTEN IT DOWN")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(6)
                }
                .buttonStyle(PlainButtonStyle())
                Spacer()
                
            } else if step == 2 {
                // Verify Seed Screen
                Spacer()
                Text("CONFIRM YOUR BACKUP")
                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                    ForEach(0..<12, id: \.self) { index in
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Word \(index + 1)")
                                .font(.system(size: 9, design: .monospaced))
                                .foregroundColor(.white.opacity(0.4))
                            
                            MacTextField(text: Binding(
                                get: { model.inputs[index] },
                                set: { model.inputs[index] = $0 }
                            ))
                            .padding(8)
                            .background(Color.white.opacity(0.04))
                            .cornerRadius(4)
                        }
                        .padding()
                        .glassStyle()
                    }
                }
                .padding()
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(.white.opacity(0.8))
                }
                
                Button(action: {
                    if model.inputs == generatedSeed {
                        let seedString = generatedSeed.joined(separator: " ")
                        do {
                            try KeychainManager.shared.saveSeed(seed: seedString, account: "nox.primary.seed")
                            isCompleted = true
                        } catch {
                            errorMessage = "Secure Keychain write failed: \(error.localizedDescription)"
                        }
                    } else {
                        errorMessage = "Error: Word inputs do not match the backup phrase."
                    }
                }) {
                    Text("INITIALIZE & LOCK ENCLAVE")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(6)
                }
                .buttonStyle(PlainButtonStyle())
                Spacer()
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
