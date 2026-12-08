import SwiftUI

// MARK: - 液态玻璃表面
/// 由「材质 + 高光渐变 + 折射描边 + 双层阴影」叠加而成的液态玻璃底板。
struct GlassSurface: View {
    var cornerRadius: CGFloat = 26
    var tint: Color? = nil
    var highlight: Double = 1.0

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
    }

    var body: some View {
        ZStack {
            // 基底：系统材质，负责背景虚化
            shape.fill(.ultraThinMaterial)

            // 玻璃体厚度：从左上到右下的柔和白雾
            shape.fill(
                LinearGradient(
                    colors: [
                        Color.white.opacity(0.28 * highlight),
                        Color.white.opacity(0.05 * highlight),
                        Color.white.opacity(0.02 * highlight)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )

            // 染色折射
            if let tint {
                shape
                    .fill(
                        LinearGradient(
                            colors: [tint.opacity(0.34), tint.opacity(0.10)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .blendMode(.plusLighter)
            }

            // 顶部内侧高光（模拟光线穿透玻璃边缘）
            shape
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.70 * highlight),
                            Color.white.opacity(0.06),
                            Color.white.opacity(0.34 * highlight)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
                .blendMode(.plusLighter)
        }
        .compositingGroup()
        .shadow(color: Color.black.opacity(0.38), radius: 26, x: 0, y: 18)
        .shadow(color: Color.black.opacity(0.20), radius: 4, x: 0, y: 2)
    }
}

// MARK: - 玻璃卡片容器
struct GlassCard<Content: View>: View {
    var cornerRadius: CGFloat = 26
    var tint: Color? = nil
    var padding: CGFloat = 18
    var content: Content

    init(cornerRadius: CGFloat = 26,
         tint: Color? = nil,
         padding: CGFloat = 18,
         @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.tint = tint
        self.padding = padding
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                GlassSurface(cornerRadius: cornerRadius, tint: tint)
            )
    }
}

// MARK: - 玻璃按钮
struct GlassButton: View {
    var title: String
    var systemImage: String? = nil
    var isProminent: Bool = false
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 15, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .foregroundStyle(isProminent ? Color.black.opacity(0.86) : Color.white.opacity(0.94))
            .background {
                if isProminent {
                    Capsule(style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color.white, Color(white: 0.88)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay {
                            Capsule(style: .continuous)
                                .strokeBorder(Color.white.opacity(0.9), lineWidth: 0.8)
                        }
                        .shadow(color: Color.black.opacity(0.30), radius: 14, x: 0, y: 8)
                } else {
                    Capsule(style: .continuous)
                        .fill(.ultraThinMaterial)
                        .overlay {
                            Capsule(style: .continuous)
                                .strokeBorder(Color.white.opacity(0.32), lineWidth: 1)
                        }
                }
            }
        }
        .buttonStyle(PressableButtonStyle())
    }
}

// MARK: - 按压反馈
struct PressableButtonStyle: ButtonStyle {
    var scale: CGFloat = 0.955

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1)
            .brightness(configuration.isPressed ? 0.07 : 0)
            .animation(.spring(response: 0.28, dampingFraction: 0.68), value: configuration.isPressed)
    }
}

// MARK: - 玻璃小标签
struct GlassTag: View {
    var text: String
    var symbol: String? = nil
    var tint: Color = .white

    var body: some View {
        HStack(spacing: 5) {
            if let symbol {
                Image(systemName: symbol)
                    .font(.system(size: 10, weight: .bold))
            }
            Text(text)
                .font(.system(size: 12, weight: .semibold, design: .rounded))
        }
        .foregroundStyle(tint.opacity(0.95))
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background {
            Capsule(style: .continuous)
                .fill(Color.white.opacity(0.10))
                .overlay {
                    Capsule(style: .continuous)
                        .strokeBorder(Color.white.opacity(0.22), lineWidth: 0.8)
                }
        }
    }
}

// MARK: - 数据小格
struct StatTile: View {
    var value: String
    var label: String
    var symbol: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: symbol)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color.white.opacity(0.55))
            Text(value)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color.white.opacity(0.50))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(
            GlassSurface(cornerRadius: 20, highlight: 0.7)
        )
    }
}

// MARK: - 页面标题
struct PageHeader: View {
    var title: String
    var subtitle: String
    var trailingSymbol: String? = nil

    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color.white.opacity(0.50))
            }
            Spacer()
            if let trailingSymbol {
                Image(systemName: trailingSymbol)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color.white.opacity(0.85))
                    .frame(width: 42, height: 42)
                    .background(
                        Circle().fill(.ultraThinMaterial)
                            .overlay {
                                Circle().strokeBorder(Color.white.opacity(0.28), lineWidth: 1)
                            }
                    )
            }
        }
    }
}
