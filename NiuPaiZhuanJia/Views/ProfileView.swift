import SwiftUI

struct ProfileView: View {
    @State private var notificationsOn = true

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                PageHeader(title: "我的",
                           subtitle: "煎了 128 块肉的人",
                           trailingSymbol: "gearshape.fill")

                profileCard
                badgeCard
                settingsCard
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }

    private var profileCard: some View {
        GlassCard(cornerRadius: 30, tint: Color(red: 0.88, green: 0.35, blue: 0.22), padding: 20) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.98, green: 0.55, blue: 0.28),
                                    Color(red: 0.80, green: 0.22, blue: 0.20)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 64, height: 64)
                        .overlay {
                            Circle().strokeBorder(Color.white.opacity(0.45), lineWidth: 1.4)
                        }
                        .shadow(color: Color(red: 0.95, green: 0.35, blue: 0.18).opacity(0.55), radius: 14)

                    Text("牛")
                        .font(.system(size: 26, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("牛排学徒")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    HStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .font(.system(size: 10, weight: .bold))
                        Text("Lv.7 · 熟练煎手")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                    }
                    .foregroundStyle(Color.white.opacity(0.62))
                }

                Spacer()
            }
        }
    }

    private var badgeCard: some View {
        GlassCard(cornerRadius: 26, padding: 18) {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("成就")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Spacer()
                    Text("3 / 12")
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color.white.opacity(0.40))
                }

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 12) {
                    badge(symbol: "flame.fill", label: "首次封边", unlocked: true, tint: Color(red: 0.95, green: 0.42, blue: 0.22))
                    badge(symbol: "star.fill", label: "五星大厨", unlocked: true, tint: Color(red: 0.95, green: 0.78, blue: 0.32))
                    badge(symbol: "thermometer", label: "温度控", unlocked: true, tint: Color(red: 0.40, green: 0.72, blue: 0.85))
                    badge(symbol: "crown.fill", label: "熟成大师", unlocked: false, tint: Color.white)
                    badge(symbol: "leaf.fill", label: "香草党", unlocked: false, tint: Color.white)
                    badge(symbol: "drop.fill", label: "黄油控", unlocked: false, tint: Color.white)
                    badge(symbol: "hourglass", label: "静置派", unlocked: false, tint: Color.white)
                    badge(symbol: "lock.fill", label: "待解锁", unlocked: false, tint: Color.white)
                }
            }
        }
    }

    private func badge(symbol: String, label: String, unlocked: Bool, tint: Color) -> some View {
        VStack(spacing: 7) {
            ZStack {
                Circle()
                    .fill(unlocked ? tint.opacity(0.28) : Color.white.opacity(0.06))
                    .frame(width: 46, height: 46)
                    .overlay {
                        Circle().strokeBorder(
                            unlocked ? tint.opacity(0.55) : Color.white.opacity(0.10),
                            lineWidth: 1
                        )
                    }
                    .shadow(color: unlocked ? tint.opacity(0.45) : .clear, radius: 10)

                Image(systemName: symbol)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(unlocked ? tint : Color.white.opacity(0.22))
            }
            Text(label)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(Color.white.opacity(unlocked ? 0.55 : 0.25))
                .lineLimit(1)
        }
    }

    private var settingsCard: some View {
        GlassCard(cornerRadius: 26, padding: 4) {
            VStack(spacing: 0) {
                settingRow(symbol: "bell.fill", title: "煎制提醒", tint: Color(red: 0.95, green: 0.45, blue: 0.30)) {
                    Toggle("", isOn: $notificationsOn)
                        .labelsHidden()
                        .tint(Color(red: 0.90, green: 0.38, blue: 0.26))
                }

                rowDivider

                settingRow(symbol: "scalemass.fill", title: "单位", tint: Color(red: 0.45, green: 0.70, blue: 0.85)) {
                    Text("公制")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.40))
                }

                rowDivider

                settingRow(symbol: "paintpalette.fill", title: "外观", tint: Color(red: 0.70, green: 0.45, blue: 0.85)) {
                    Text("液态玻璃")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.40))
                }

                rowDivider

                settingRow(symbol: "info.circle.fill", title: "关于", tint: Color.white.opacity(0.55)) {
                    Text("v1.0")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.40))
                }
            }
        }
    }

    private func settingRow<Trailing: View>(symbol: String,
                                           title: String,
                                           tint: Color,
                                           @ViewBuilder trailing: () -> Trailing) -> some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 30, height: 30)
                .background(
                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                        .fill(tint.opacity(0.16))
                )

            Text(title)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.88))

            Spacer()
            trailing()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
    }

    private var rowDivider: some View {
        Rectangle()
            .fill(Color.white.opacity(0.07))
            .frame(height: 0.8)
            .padding(.leading, 56)
    }
}

#Preview {
    ZStack {
        GlassBackdrop()
        ProfileView()
    }
    .preferredColorScheme(.dark)
}
