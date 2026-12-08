import SwiftUI

struct DonenessView: View {
    @State private var selected: Doneness = .mediumRare

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                PageHeader(title: "熟度图谱",
                           subtitle: "从近生到全熟，六档中心温度",
                           trailingSymbol: "info.circle")

                ringCard
                colorBarCard
                noteCard
                listCard
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }

    // MARK: 环形选择
    private var ringCard: some View {
        GlassCard(cornerRadius: 34, tint: selected.tint, padding: 24) {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.08), lineWidth: 16)

                    Circle()
                        .trim(from: 0, to: max(0.02, selected.progress))
                        .stroke(
                            AngularGradient(
                                colors: [
                                    Doneness.blue.tint,
                                    Doneness.rare.tint,
                                    Doneness.mediumRare.tint,
                                    Doneness.medium.tint,
                                    Doneness.mediumWell.tint,
                                    Doneness.wellDone.tint
                                ],
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 16, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .shadow(color: selected.tint.opacity(0.55), radius: 12)
                        .animation(.spring(response: 0.5, dampingFraction: 0.78), value: selected)

                    VStack(spacing: 6) {
                        Text(selected.rawValue)
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text(selected.englishName.uppercased())
                            .font(.system(size: 10, weight: .heavy, design: .rounded))
                            .tracking(1.6)
                            .foregroundStyle(Color.white.opacity(0.40))
                        HStack(spacing: 4) {
                            Image(systemName: "thermometer")
                                .font(.system(size: 12, weight: .bold))
                            Text(selected.coreTemp)
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                        }
                        .foregroundStyle(Color.white.opacity(0.78))
                        .padding(.top, 4)
                    }
                }
                .frame(width: 216, height: 216)
                .frame(maxWidth: .infinity)

                HStack(spacing: 8) {
                    ForEach(Doneness.allCases) { item in
                        Button {
                            withAnimation(.spring(response: 0.42, dampingFraction: 0.76)) {
                                selected = item
                            }
                        } label: {
                            VStack(spacing: 5) {
                                Circle()
                                    .fill(item.tint)
                                    .frame(width: 10, height: 10)
                                    .overlay {
                                        Circle().strokeBorder(Color.white.opacity(0.5), lineWidth: 0.8)
                                    }
                                Text(item.shortName)
                                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                                    .foregroundStyle(selected == item ? Color.white : Color.white.opacity(0.42))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 9)
                            .background {
                                if selected == item {
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .fill(Color.white.opacity(0.14))
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .strokeBorder(Color.white.opacity(0.24), lineWidth: 0.8)
                                        }
                                }
                            }
                        }
                        .buttonStyle(PressableButtonStyle(scale: 0.9))
                    }
                }
            }
        }
    }

    // MARK: 肉色渐变条
    private var colorBarCard: some View {
        GlassCard(cornerRadius: 26, padding: 18) {
            VStack(alignment: .leading, spacing: 12) {
                Text("肉色变化")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.85))

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule(style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: Doneness.allCases.map { $0.tint },
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(height: 14)
                            .overlay {
                                Capsule(style: .continuous)
                                    .strokeBorder(Color.white.opacity(0.22), lineWidth: 1)
                            }

                        Circle()
                            .fill(Color.white)
                            .frame(width: 9, height: 9)
                            .shadow(color: .black.opacity(0.5), radius: 4)
                            .offset(x: geo.size.width * selected.progress - 4.5)
                            .animation(.spring(response: 0.42, dampingFraction: 0.8), value: selected)
                    }
                    .frame(height: 22)
                    .frame(maxHeight: .infinity, alignment: .center)
                }
                .frame(height: 22)

                HStack {
                    Text("生")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.35))
                    Spacer()
                    Text("熟")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.35))
                }
            }
        }
    }

    // MARK: 说明卡
    private var noteCard: some View {
        GlassCard(cornerRadius: 26, tint: selected.tint, padding: 18) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Circle()
                        .fill(selected.tint)
                        .frame(width: 7, height: 7)
                        .shadow(color: selected.tint, radius: 6)
                    Text("\(selected.rawValue) · \(selected.englishName)")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
                Text(selected.note)
                    .font(.system(size: 13, weight: .regular))
                    .lineSpacing(4)
                    .foregroundStyle(Color.white.opacity(0.62))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    // MARK: 温度表
    private var listCard: some View {
        GlassCard(cornerRadius: 26, padding: 16) {
            VStack(spacing: 0) {
                ForEach(Array(Doneness.allCases.enumerated()), id: \.element.id) { pair in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(pair.element.tint)
                            .frame(width: 8, height: 8)
                        Text(pair.element.rawValue)
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(Color.white.opacity(0.88))
                        Text(pair.element.englishName)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundStyle(Color.white.opacity(0.35))
                        Spacer()
                        Text(pair.element.coreTemp)
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(Color.white.opacity(0.72))
                    }
                    .padding(.vertical, 11)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation(.spring(response: 0.42, dampingFraction: 0.76)) {
                            selected = pair.element
                        }
                    }

                    if pair.offset < Doneness.allCases.count - 1 {
                        Rectangle()
                            .fill(Color.white.opacity(0.07))
                            .frame(height: 0.8)
                    }
                }
            }
        }
    }
}

#Preview {
    ZStack {
        GlassBackdrop()
        DonenessView()
    }
    .preferredColorScheme(.dark)
}
