import SwiftUI

struct HomeView: View {
    @Binding var selection: AppTab
    @State private var featuredDoneness: Doneness = .mediumRare

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                PageHeader(title: "牛排专家",
                           subtitle: "每一块肉，都值得被认真对待",
                           trailingSymbol: "bell.fill")
                    .padding(.bottom, 4)

                heroCard
                donenessStrip
                statsRow
                tipsCard
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }

    // MARK: 主推卡
    private var heroCard: some View {
        GlassCard(cornerRadius: 30, tint: featuredDoneness.tint, padding: 20) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    GlassTag(text: "今日推荐", symbol: "sparkles")
                    Spacer()
                    Text("干式熟成 21 天")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.55))
                }

                VStack(alignment: .leading, spacing: 6) {
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text("肋眼牛排")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Image(systemName: "fork.knife")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Color.white.opacity(0.40))
                    }
                    Text("Ribeye · 谷饲 270 天")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.white.opacity(0.52))
                }

                HStack(spacing: 0) {
                    metric(value: "3.2", unit: "cm", label: "厚度")
                    divider
                    metric(value: "450", unit: "g", label: "重量")
                    divider
                    metric(value: featuredDoneness.shortName, unit: "", label: "建议熟度")
                }
                .padding(.vertical, 14)
                .background {
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(Color.white.opacity(0.06))
                        .overlay {
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .strokeBorder(Color.white.opacity(0.10), lineWidth: 0.8)
                        }
                }

                GlassButton(title: "开始煎制", systemImage: "flame.fill", isProminent: true) {
                    selection = .sear
                }
            }
        }
    }

    private func metric(value: String, unit: String, label: String) -> some View {
        VStack(spacing: 4) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                if !unit.isEmpty {
                    Text(unit)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color.white.opacity(0.55))
                }
            }
            Text(label)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(Color.white.opacity(0.45))
        }
        .frame(maxWidth: .infinity)
    }

    private var divider: some View {
        Rectangle()
            .fill(Color.white.opacity(0.10))
            .frame(width: 0.8, height: 28)
    }

    // MARK: 熟度横向选择
    private var donenessStrip: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("选择熟度")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.85))
                Spacer()
                Text("左右滑动")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(Color.white.opacity(0.35))
            }
            .padding(.horizontal, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(Doneness.allCases) { item in
                        donenessChip(item)
                    }
                }
                .padding(.horizontal, 2)
                .padding(.vertical, 6)
            }
        }
    }

    private func donenessChip(_ item: Doneness) -> some View {
        let isActive = (featuredDoneness == item)

        return Button {
            withAnimation(.spring(response: 0.34, dampingFraction: 0.74)) {
                featuredDoneness = item
            }
        } label: {
            VStack(spacing: 6) {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [item.tint, item.tint.opacity(0.45)],
                            center: .center,
                            startRadius: 0,
                            endRadius: 22
                        )
                    )
                    .frame(width: 26, height: 26)
                    .overlay {
                        Circle().strokeBorder(Color.white.opacity(isActive ? 0.85 : 0.30), lineWidth: 1.2)
                    }
                    .shadow(color: item.tint.opacity(isActive ? 0.7 : 0), radius: 10)

                Text(item.shortName)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(isActive ? Color.white : Color.white.opacity(0.55))

                Text(item.coreTemp)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(Color.white.opacity(isActive ? 0.6 : 0.3))
            }
            .frame(width: 68)
            .padding(.vertical, 12)
            .background {
                GlassSurface(cornerRadius: 20,
                             tint: isActive ? item.tint : nil,
                             highlight: isActive ? 1.1 : 0.6)
            }
        }
        .buttonStyle(PressableButtonStyle(scale: 0.93))
    }

    // MARK: 数据格
    private var statsRow: some View {
        HStack(spacing: 10) {
            StatTile(value: "128", label: "累计煎制", symbol: "flame")
            StatTile(value: "4.9", label: "平均评分", symbol: "star.fill")
            StatTile(value: "21", label: "收藏菜谱", symbol: "bookmark.fill")
        }
    }

    // MARK: 要点卡
    private var tipsCard: some View {
        GlassCard(cornerRadius: 26, padding: 18) {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("煎制三要点")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color.white.opacity(0.30))
                }

                tipRow(index: "01", title: "彻底回温", detail: "出锅前 20 分钟取出，室温回温再下锅。")
                tipRow(index: "02", title: "高温封边", detail: "铸铁锅冒烟后下肉，每面 90 秒形成焦壳。")
                tipRow(index: "03", title: "静置醒肉", detail: "离火静置 5 分钟，让肉汁重新分布。")
            }
        }
    }

    private func tipRow(index: String, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(index)
                .font(.system(size: 11, weight: .heavy, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.45))
                .frame(width: 22, height: 22)
                .background(
                    Circle().fill(Color.white.opacity(0.08))
                        .overlay {
                            Circle().strokeBorder(Color.white.opacity(0.14), lineWidth: 0.8)
                        }
                )

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.92))
                Text(detail)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(Color.white.opacity(0.48))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

#Preview {
    ZStack {
        GlassBackdrop()
        HomeView(selection: .constant(.home))
    }
    .preferredColorScheme(.dark)
}
