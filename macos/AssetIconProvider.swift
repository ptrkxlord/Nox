import SwiftUI

struct VisualEffectView: NSViewRepresentable {
    let material: NSVisualEffectView.Material
    let blendingMode: NSVisualEffectView.BlendingMode
    
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = material
        view.blendingMode = blendingMode
        view.state = .active
        return view
    }
    
    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {
        nsView.material = material
        nsView.blendingMode = blendingMode
    }
}

// Vector Coin shapes drawing SVG-like path structures
struct BitcoinLogoShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.size.width
        let height = rect.size.height
        path.addEllipse(in: rect)
        // Draw inner B structure
        path.move(to: CGPoint(x: width * 0.35, y: height * 0.25))
        path.addLine(to: CGPoint(x: width * 0.35, y: height * 0.75))
        path.move(to: CGPoint(x: width * 0.35, y: height * 0.25))
        path.addQuadCurve(to: CGPoint(x: width * 0.65, y: height * 0.45), control: CGPoint(x: width * 0.75, y: height * 0.30))
        path.addQuadCurve(to: CGPoint(x: width * 0.35, y: height * 0.50), control: CGPoint(x: width * 0.70, y: height * 0.50))
        path.addQuadCurve(to: CGPoint(x: width * 0.70, y: height * 0.70), control: CGPoint(x: width * 0.80, y: height * 0.55))
        path.addQuadCurve(to: CGPoint(x: width * 0.35, y: height * 0.75), control: CGPoint(x: width * 0.70, y: height * 0.80))
        return path
    }
}

struct EthereumLogoShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.size.width
        let h = rect.size.height
        // Top pyramid front-right
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.1))
        path.addLine(to: CGPoint(x: w * 0.75, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.62))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.1))
        // Top pyramid front-left
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.1))
        path.addLine(to: CGPoint(x: w * 0.25, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.62))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.1))
        // Bottom pyramid
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.66))
        path.addLine(to: CGPoint(x: w * 0.75, y: h * 0.54))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.9))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.66))
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.66))
        path.addLine(to: CGPoint(x: w * 0.25, y: h * 0.54))
        path.addLine(to: CGPoint(x: w * 0.5, y: h * 0.9))
        return path
    }
}

struct AssetIconProvider {
    static func drawLogo(for symbol: String) -> some View {
        ZStack {
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 38, height: 38)
            
            Group {
                if symbol == "BTC" {
                    BitcoinLogo()
                } else if symbol == "ETH" {
                    EthereumLogo()
                } else if symbol == "SOL" {
                    SolanaLogo()
                } else if symbol == "TON" {
                    TonLogo()
                } else if symbol == "BNB" {
                    BnbLogo()
                } else if symbol == "TRX" {
                    TronLogo()
                } else {
                    Circle().stroke(Color.white, lineWidth: 1.5).frame(width: 16, height: 16)
                }
            }
        }
    }
}

// Precise monochrome vector drawings for standard coins
struct BitcoinLogo: View {
    var body: some View {
        BitcoinLogoShape()
            .stroke(Color.white, lineWidth: 1.5)
            .frame(width: 18, height: 18)
    }
}

struct EthereumLogo: View {
    var body: some View {
        EthereumLogoShape()
            .stroke(Color.white, lineWidth: 1.5)
            .frame(width: 16, height: 20)
    }
}

struct SolanaLogo: View {
    var body: some View {
        Path { path in
            path.move(to: CGPoint(x: 4, y: 5))
            path.addLine(to: CGPoint(x: 16, y: 5))
            path.addLine(to: CGPoint(x: 14, y: 8))
            path.addLine(to: CGPoint(x: 2, y: 8))
            path.closeSubpath()
            
            path.move(to: CGPoint(x: 2, y: 10))
            path.addLine(to: CGPoint(x: 14, y: 10))
            path.addLine(to: CGPoint(x: 16, y: 13))
            path.addLine(to: CGPoint(x: 4, y: 13))
            path.closeSubpath()
        }
        .stroke(Color.white, lineWidth: 1.5)
        .frame(width: 18, height: 18)
    }
}

struct TonLogo: View {
    var body: some View {
        Path { path in
            // Outer triangle outline
            path.move(to: CGPoint(x: 9, y: 2))
            path.addLine(to: CGPoint(x: 17, y: 14))
            path.addLine(to: CGPoint(x: 1, y: 14))
            path.closeSubpath()
            // Inner check lines
            path.move(to: CGPoint(x: 9, y: 6))
            path.addLine(to: CGPoint(x: 13, y: 11))
            path.move(to: CGPoint(x: 9, y: 6))
            path.addLine(to: CGPoint(x: 5, y: 11))
        }
        .stroke(Color.white, lineWidth: 1.5)
        .frame(width: 18, height: 18)
    }
}

struct BnbLogo: View {
    var body: some View {
        Path { path in
            // Top diamond
            path.move(to: CGPoint(x: 9, y: 2))
            path.addLine(to: CGPoint(x: 13, y: 6))
            path.addLine(to: CGPoint(x: 9, y: 10))
            path.addLine(to: CGPoint(x: 5, y: 6))
            path.closeSubpath()
            // Bottom diamond
            path.move(to: CGPoint(x: 9, y: 10))
            path.addLine(to: CGPoint(x: 13, y: 14))
            path.addLine(to: CGPoint(x: 9, y: 18))
            path.addLine(to: CGPoint(x: 5, y: 14))
            path.closeSubpath()
        }
        .stroke(Color.white, lineWidth: 1.5)
        .frame(width: 18, height: 18)
    }
}

struct TronLogo: View {
    var body: some View {
        Path { path in
            // Clean 3D pyramid vector
            path.move(to: CGPoint(x: 9, y: 2))
            path.addLine(to: CGPoint(x: 16, y: 15))
            path.addLine(to: CGPoint(x: 2, y: 15))
            path.closeSubpath()
            path.move(to: CGPoint(x: 9, y: 2))
            path.addLine(to: CGPoint(x: 9, y: 15))
        }
        .stroke(Color.white, lineWidth: 1.5)
        .frame(width: 18, height: 18)
    }
}
