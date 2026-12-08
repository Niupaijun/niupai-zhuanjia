import SwiftUI

/// 深色底 + 多处彩色光斑，用来「照亮」上方的玻璃层。
/// 液态玻璃必须在有内容可折射时才好看，这层就是它的折射源。
struct GlassBackdrop: View {
    var body: some View {
        ZStack {
            Color(red: 0.045, green: 0.048, blue: 0.062)

            // 炉火主光
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.92, green: 0.30, blue: 0.16).opacity(0.75), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: 230
                    )
                )
                .frame(width: 460, height: 460)
                .blur(radius: 60)
                .offset(x: -140, y: -300)

            // 紫红侧光
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.58, green: 0.20, blue: 0.48).opacity(0.62), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: 220
                    )
                )
                .frame(width: 440, height: 440)
                .blur(radius: 70)
                .offset(x: 175, y: -120)

            // 青绿冷光（对比色，制造玻璃边缘的彩色折射）
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.14, green: 0.50, blue: 0.58).opacity(0.48), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: 210
                    )
                )
                .frame(width: 420, height: 420)
                .blur(radius: 70)
                .offset(x: -70, y: 340)

            // 底部暖光
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.95, green: 0.55, blue: 0.25).opacity(0.32), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: 180
                    )
                )
                .frame(width: 380, height: 380)
                .blur(radius: 80)
                .offset(x: 120, y: 420)

            // 细噪点，让玻璃表面有颗粒质感
            NoiseOverlay()
                .opacity(0.16)
        }
        .ignoresSafeArea()
        .background(Color.black)
    }
}

/// 用 Canvas 画一层极细噪点，模拟真实玻璃的粗糙面。
struct NoiseOverlay: View {
    var body: some View {
        Canvas { context, size in
            var generator = SystemRandomNumberGenerator()
            let count = Int(size.width * size.height / 900)
            for _ in 0..<count {
                let x = Double.random(in: 0..<size.width, using: &generator)
                let y = Double.random(in: 0..<size.height, using: &generator)
                let alpha = Double.random(in: 0.15...0.5, using: &generator)
                let rect = CGRect(x: x, y: y, width: 1, height: 1)
                context.fill(Path(rect), with: .color(.white.opacity(alpha)))
            }
        }
        .blendMode(.plusLighter)
        .allowsHitTesting(false)
    }
}
