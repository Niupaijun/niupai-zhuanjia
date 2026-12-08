import SwiftUI

struct GuideView: View {
    @State private var filter: String = "全部"
    @State private var expanded: UUID? = nil

    private let filters = ["全部", "高脂", "瘦肉", "带骨"]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                PageHeader(title: "部位指南",
                           subtitle: "选对肉，比会煎更重要",
                           trailingSymbol: "magnifyingglass")

                filterBar

                ForEach(Cut.samples) { cut in
                    cutCard(cut)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(filters, id: \.self) { item in
                    Button {
                        withAnimation(.spring(response: 0.32, dampingFraction: 0.78)) {
                            filter = item
                        }
                    } label: {
                        Text(item)
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundStyle(filter == item ? Color.black.opacity(0.82) : Color.white.opacity(0.70))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 9)
                            .background {
                                if filter == item {
                                    Capsule(style: .continuous)
                                        .fill(Color.white.opacity(0.92))
                                } else {
                                    Capsule(style: .continuous)
                                        .fill(.ultraThinMaterial)
                                        .overlay {
                                            Capsule(style: .continuous)
                                                .strokeBorder(Color.white.opacity(0.20), lineWidth: 0.8)
                                        }
                                }
                            }
                    }
                    .buttonStyle(PressableButtonStyle(scale: 0.94))
                }
            }
            .padding(.vertical, 2)
        }
    }

    private func cutCard(_ cut: Cut) -> some View {
        let isExpanded = (expanded == cut.id)

        return Button {
            withAnimation(.spring(response: 0.38, dampingFraction: 0.76)) {
                expanded = isExpanded ? nil : cut.id
            }
        } label: {
            GlassCard(cornerRadius: 26, tint: cut.tint, padding: 16) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 14) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [cut.tint.opacity(0.85), cut.tint.opacity(0.35)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 52, height: 52)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .strokeBorder(Color.white.opacity(0.30), lineWidth: 1)
                                }

                            Image(systemName: cut.symbol)
                                .font(.system(size: 21, weight: .semibold))
                                .foregroundStyle(.white)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(cut.name)
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                            Text(cut.englishName)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundStyle(Color.white.opacity(0.42))
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 4) {
                            Text(cut.recommend)
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background {
                                    Capsule(style: .continuous)
                                        .fill(Color.white.opacity(0.12))
                                        .overlay {
                                            Capsule(style: .continuous)
                                                .strokeBorder(Color.white.opacity(0.24), lineWidth: 0.8)
                                        }
                                }
                            Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(Color.white.opacity(0.30))
                        }
                    }

                    HStack(spacing: 8) {
                        GlassTag(text: cut.fatLevel, symbol: "drop.fill")
                        GlassTag(text: cut.texture, symbol: "waveform.path")
                        Spacer(minLength: 0)
                    }

                    if isExpanded {
                        VStack(alignment: .leading, spacing: 8) {
                            Rectangle()
                                .fill(Color.white.opacity(0.10))
                                .frame(height: 0.8)

                            Text("厚切 2.5–3.5cm，铸铁锅大火封边，出锅静置 5 分钟。\(cut.name)适合\(cut.recommend)，能最大程度保留\(cut.texture)的特点。")
                                .font(.system(size: 12, weight: .regular))
                                .lineSpacing(4)
                                .foregroundStyle(Color.white.opacity(0.55))
                                .fixedSize(horizontal: false, vertical: true)
                                .padding(.top, 2)
                        }
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                }
            }
        }
        .buttonStyle(PressableButtonStyle(scale: 0.985))
    }
}

#Preview {
    ZStack {
        GlassBackdrop()
        GuideView()
    }
    .preferredColorScheme(.dark)
}
