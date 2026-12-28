import SwiftUI

enum EVPTheme {
    static let orange = Color(red: 1.0, green: 0.48, blue: 0.08)
    static let orangeLight = Color(red: 1.0, green: 0.65, blue: 0.22)
    static let background = Color(red: 0.035, green: 0.03, blue: 0.055)
}

/// Liquid Glass surface. Uses the real iOS 26 glassEffect when available,
/// and a material + specular rim fallback on earlier systems so the
/// design still reads as floating glass everywhere.
struct GlassModifier: ViewModifier {
    var cornerRadius: CGFloat = 24
    var tint: Color? = nil

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content
                .background(tint?.opacity(0.35) ?? Color.clear)
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay(rim)
        } else {
            content
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .background((tint ?? Color.white).opacity(tint == nil ? 0.06 : 0.28),
                            in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay(rim)
                .shadow(color: .black.opacity(0.35), radius: 18, y: 8)
        }
    }

    private var rim: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .strokeBorder(
                LinearGradient(colors: [.white.opacity(0.55), .white.opacity(0.08), .white.opacity(0.25)],
                               startPoint: .topLeading, endPoint: .bottomTrailing),
                lineWidth: 1)
    }
}

extension View {
    func liquidGlass(cornerRadius: CGFloat = 24, tint: Color? = nil) -> some View {
        modifier(GlassModifier(cornerRadius: cornerRadius, tint: tint))
    }
}

/// Phosphor Fill icon (bundled SVG, template-rendered). See CREDITS.md.
struct PhIcon: View {
    let name: String
    var size: CGFloat = 22
    var body: some View {
        Image("ph-\(name)")
            .resizable()
            .renderingMode(.template)
            .scaledToFit()
            .frame(width: size, height: size)
    }
}

struct GlassCircleButton: View {
    let icon: String
    var size: CGFloat = 46
    var iconSize: CGFloat = 21
    var tint: Color? = nil
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            PhIcon(name: icon, size: iconSize)
                .foregroundStyle(.white)
                .frame(width: size, height: size)
                .liquidGlass(cornerRadius: size / 2, tint: tint)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

func formatTime(_ seconds: TimeInterval) -> String {
    guard seconds.isFinite, seconds >= 0 else { return "0:00" }
    let total = Int(seconds.rounded())
    let h = total / 3600, m = (total % 3600) / 60, s = total % 60
    return h > 0 ? String(format: "%d:%02d:%02d", h, m, s)
                 : String(format: "%d:%02d", m, s)
}
