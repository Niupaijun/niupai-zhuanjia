import SwiftUI

struct RootView: View {
    @State private var selection: AppTab = .home

    var body: some View {
        ZStack {
            GlassBackdrop()

            Group {
                switch selection {
                case .home:
                    HomeView(selection: $selection)
                case .doneness:
                    DonenessView()
                case .sear:
                    SearView()
                case .guide:
                    GuideView()
                case .profile:
                    ProfileView()
                }
            }
            .transition(.opacity.combined(with: .scale(scale: 0.985)))
        }
        .animation(.easeInOut(duration: 0.22), value: selection)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            GlassTabBar(selection: $selection)
                .padding(.horizontal, 22)
                .padding(.bottom, 4)
        }
        .preferredColorScheme(.dark)
        .statusBarHidden(false)
    }
}

// MARK: - 液态玻璃导航栏
struct GlassTabBar: View {
    @Binding var selection: AppTab
    @Namespace private var pillNamespace

    var body: some View {
        HStack(spacing: 2) {
            ForEach(AppTab.allCases) { tab in
                tabButton(for: tab)
            }
        }
        .padding(6)
        .background {
            GlassSurface(cornerRadius: 34, highlight: 1.05)
        }
        .padding(.top, 6)
    }

    private func tabButton(for tab: AppTab) -> some View {
        let isSelected = (selection == tab)

        return Button {
            withAnimation(.spring(response: 0.36, dampingFraction: 0.72)) {
                selection = tab
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 17, weight: .semibold))
                    .frame(height: 20)
                Text(tab.rawValue)
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
            }
            .foregroundStyle(isSelected ? Color.black.opacity(0.82) : Color.white.opacity(0.62))
            .frame(width: 64, height: 52)
            .background {
                if isSelected {
                    Capsule(style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color.white, Color(white: 0.92)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay {
                            Capsule(style: .continuous)
                                .strokeBorder(Color.white.opacity(0.95), lineWidth: 0.8)
                        }
                        .shadow(color: Color.white.opacity(0.22), radius: 8, x: 0, y: 2)
                        .matchedGeometryEffect(id: "selectionPill", in: pillNamespace)
                }
            }
        }
        .buttonStyle(PressableButtonStyle(scale: 0.90))
    }
}

#Preview {
    RootView()
}
