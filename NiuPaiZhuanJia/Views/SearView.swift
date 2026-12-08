import SwiftUI
import Foundation

struct SearView: View {
    @State private var isRunning = false
    @State private var stage: Int = 0

    private let stages = ["回温", "封边", "翻面", "静置"]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                PageHeader(title: "煎制台",
                           subtitle: "肋眼 · 3.2cm · 三分熟",
                           trailingSymbol: "slider.horizontal.3")

                dialCard
                stageStrip
                stepsCard
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }

    // MARK: 表盘
    private var dialCard: some View {
        GlassCard(cornerRadius: 34, tint: Color(red: 0.92, green: 0.36, blue: 0.20), padding: 22) {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.07), lineWidth: 18)

                    // 刻度
                    ForEach(0..<60, id: \.self) { tick in
                        Capsule()
                            .fill(Color.white.opacity(tick % 5 == 0 ? 0.32 : 0.14))
                            .frame(width: 1.5, height: tick % 5 == 0 ? 9 : 4)
                            .offset(y: -88)
                            .rotationEffect(.degrees(Double(tick) * 6))
                    }

                    Circle()
                        .trim(from: 0, to: isRunning ? 0.62 : 0.0)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color(red: 1.0, green: 0.62, blue: 0.30),
                                    Color(red: 0.95, green: 0.28, blue: 0.16)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 18, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .shadow(color: Color(red: 0.95, green: 0.35, blue: 0.18).opacity(0.65), radius: 14)
                        .animation(.easeInOut(duration: 1.1), value: isRunning)

                    VStack(spacing: 6) {
                        Text(isRunning ? "01:32" : "02:30")
                            .font(.system(size: 46, weight: .light, design: .rounded))
                            .monospacedDigit()
                            .foregroundStyle(.white)
                        Text(isRunning ? "侧面一 · 煎制中" : "轻触开始计时")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundStyle(Color.white.opacity(isRunning ? 0.75 : 0.38))
                    }
                }
                .frame(width: 190, height: 190)
                .frame(maxWidth: .infinity)

                HStack(spacing: 10) {
                    GlassButton(title: isRunning ? "暂停" : "开始计时",
                                systemImage: isRunning ? "pause.fill" : "play.fill",
                                isProminent: true) {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            isRunning.toggle()
                        }
                    }
                    GlassButton(title: "重置", systemImage: "arrow.counterclockwise") {
                        withAnimation(.easeOut(duration: 0.3)) {
                            isRunning = false
                        }
                    }
                    .frame(width: 118)
                }
            }
        }
    }

    // MARK: 阶段指示
    private var stageStrip: some View {
        HStack(spacing: 6) {
            ForEach(Array(stages.enumerated()), id: \.offset) { pair in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        stage = pair.offset
                    }
                } label: {
                    VStack(spacing: 6) {
                        Text(String(format: "%02d", pair.offset + 1))
                            .font(.system(size: 9, weight: .heavy, design: .rounded))
                            .foregroundStyle(Color.white.opacity(stage == pair.offset ? 0.55 : 0.25))
                        Text(pair.element)
                            .font(.system(size: 12, weight: .semibold, design: .rounded))
                            .foregroundStyle(stage == pair.offset ? Color.white : Color.white.opacity(0.45))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background {
                        GlassSurface(cornerRadius: 16,
                                     tint: stage == pair.offset ? Color(red: 0.92, green: 0.40, blue: 0.22) : nil,
                                     highlight: stage == pair.offset ? 1.0 : 0.5)
                    }
                }
                .buttonStyle(PressableButtonStyle(scale: 0.93))
            }
        }
    }

    // MARK: 步骤
    private var stepsCard: some View {
        GlassCard(cornerRadius: 26, padding: 18) {
            VStack(alignment: .leading, spacing: 16) {
                Text("煎制流程")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                stepRow(number: "1", title: "回温 20 分钟",
                        detail: "从冷藏取出，厨房纸吸干表面水分，室温静置。",
                        color: Color(red: 0.55, green: 0.70, blue: 0.85))
                connector
                stepRow(number: "2", title: "高温封边 90 秒 × 2",
                        detail: "铸铁锅烧至冒青烟，下橄榄油，每面各煎 90 秒。",
                        color: Color(red: 0.95, green: 0.55, blue: 0.28))
                connector
                stepRow(number: "3", title: "加黄油淋香 30 秒",
                        detail: "转中小火，加黄油、蒜、迷迭香，用勺反复淋油。",
                        color: Color(red: 0.95, green: 0.75, blue: 0.35))
                connector
                stepRow(number: "4", title: "静置 5 分钟再切",
                        detail: "铝箔纸松盖，让纤维重新吸收肉汁，切开会更粉嫩。",
                        color: Color(red: 0.60, green: 0.78, blue: 0.62))
            }
        }
    }

    private func stepRow(number: String, title: String, detail: String, color: Color) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.system(size: 12, weight: .heavy, design: .rounded))
                .foregroundStyle(Color.black.opacity(0.75))
                .frame(width: 24, height: 24)
                .background(
                    Circle().fill(color)
                        .shadow(color: color.opacity(0.6), radius: 8)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.92))
                Text(detail)
                    .font(.system(size: 12, weight: .regular))
                    .lineSpacing(3)
                    .foregroundStyle(Color.white.opacity(0.48))
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }

    private var connector: some View {
        Rectangle()
            .fill(Color.white.opacity(0.10))
            .frame(width: 1, height: 12)
            .padding(.leading, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ZStack {
        GlassBackdrop()
        SearView()
    }
    .preferredColorScheme(.dark)
}
