import SwiftUI

// MARK: - 熟度模型

enum Doneness: String, CaseIterable, Identifiable {
    case blue = "近生"
    case rare = "一分熟"
    case mediumRare = "三分熟"
    case medium = "五分熟"
    case mediumWell = "七分熟"
    case wellDone = "全熟"

    var id: String { rawValue }

    var englishName: String {
        switch self {
        case .blue: return "Blue Rare"
        case .rare: return "Rare"
        case .mediumRare: return "Medium Rare"
        case .medium: return "Medium"
        case .mediumWell: return "Medium Well"
        case .wellDone: return "Well Done"
        }
    }

    var shortName: String {
        switch self {
        case .blue: return "近生"
        case .rare: return "一分"
        case .mediumRare: return "三分"
        case .medium: return "五分"
        case .mediumWell: return "七分"
        case .wellDone: return "全熟"
        }
    }

    var coreTemp: String {
        switch self {
        case .blue: return "46℃"
        case .rare: return "49℃"
        case .mediumRare: return "54℃"
        case .medium: return "60℃"
        case .mediumWell: return "66℃"
        case .wellDone: return "71℃+"
        }
    }

    var note: String {
        switch self {
        case .blue:
            return "表面焦壳，内部几乎全生。只适合极新鲜的厚切牛肉，口感接近刺身。"
        case .rare:
            return "外层焦香，内部深红多汁。需要 2.5cm 以上的厚切，煎后必须静置。"
        case .mediumRare:
            return "公认最平衡的熟度，中心呈温热的玫瑰粉。肋眼、西冷的最佳选择。"
        case .medium:
            return "粉色渐浅，油脂开始融化释放。适合脂肪较多的部位，容错率高。"
        case .mediumWell:
            return "中心只剩淡淡的粉色，肉质紧实。适合牙口一般、又不想太干的人。"
        case .wellDone:
            return "完全熟透，几乎无粉色。需要低温慢煎，否则容易干柴。"
        }
    }

    var tint: Color {
        switch self {
        case .blue: return Color(red: 0.62, green: 0.16, blue: 0.22)
        case .rare: return Color(red: 0.80, green: 0.18, blue: 0.22)
        case .mediumRare: return Color(red: 0.90, green: 0.30, blue: 0.22)
        case .medium: return Color(red: 0.92, green: 0.45, blue: 0.24)
        case .mediumWell: return Color(red: 0.80, green: 0.50, blue: 0.32)
        case .wellDone: return Color(red: 0.60, green: 0.40, blue: 0.30)
        }
    }

    var index: Int {
        Doneness.allCases.firstIndex(of: self) ?? 0
    }

    var progress: Double {
        let total = Doneness.allCases.count - 1
        guard total > 0 else { return 0 }
        return Double(index) / Double(total)
    }
}

// MARK: - 部位模型

struct Cut: Identifiable {
    let id = UUID()
    let name: String
    let englishName: String
    let symbol: String
    let fatLevel: String
    let texture: String
    let recommend: String
    let tint: Color
}

extension Cut {
    static let samples: [Cut] = [
        Cut(name: "肋眼", englishName: "Ribeye", symbol: "circle.hexagongrid.fill",
            fatLevel: "脂肪丰盈", texture: "柔嫩多汁", recommend: "三分熟",
            tint: Color(red: 0.90, green: 0.32, blue: 0.24)),
        Cut(name: "西冷", englishName: "Sirloin", symbol: "triangle.fill",
            fatLevel: "脂肪适中", texture: "紧实有嚼劲", recommend: "三分熟",
            tint: Color(red: 0.86, green: 0.45, blue: 0.28)),
        Cut(name: "菲力", englishName: "Tenderloin", symbol: "drop.fill",
            fatLevel: "脂肪极少", texture: "极致细嫩", recommend: "五分熟",
            tint: Color(red: 0.78, green: 0.28, blue: 0.36)),
        Cut(name: "T 骨", englishName: "T-Bone", symbol: "t.square.fill",
            fatLevel: "肥瘦兼备", texture: "双重口感", recommend: "五分熟",
            tint: Color(red: 0.72, green: 0.38, blue: 0.30)),
        Cut(name: "牛小排", englishName: "Short Rib", symbol: "square.stack.3d.up.fill",
            fatLevel: "脂肪丰厚", texture: "入口即化", recommend: "七分熟",
            tint: Color(red: 0.80, green: 0.36, blue: 0.22))
    ]
}

// MARK: - 导航

enum AppTab: String, CaseIterable, Identifiable {
    case home = "首页"
    case doneness = "熟度"
    case sear = "煎制"
    case guide = "指南"
    case profile = "我的"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .home: return "flame.fill"
        case .doneness: return "thermometer"
        case .sear: return "timer"
        case .guide: return "book.closed.fill"
        case .profile: return "person.fill"
        }
    }
}
