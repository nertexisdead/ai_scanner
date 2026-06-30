//
//  ContentView.swift
//  AI Scanner
//
//  Created by nertexisdead on 29.06.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedMode: ScannerMode = .text

    var body: some View {
        GeometryReader { geometry in
            let isCompact = geometry.size.height < 760

            ZStack {
                DeadInsideBackdrop()

                VStack(spacing: 0) {
                    ScannerHeader(mode: selectedMode)
                        .padding(.horizontal, 20)

                    StatusStrip(mode: selectedMode)
                        .padding(.horizontal, 20)
                        .padding(.top, isCompact ? 10 : 14)

                    Spacer(minLength: isCompact ? 10 : 16)

                    ScanViewport(mode: selectedMode, isCompact: isCompact)
                        .padding(.horizontal, isCompact ? 28 : 22)

                    Spacer(minLength: isCompact ? 10 : 16)

                    AnalysisPanel(mode: selectedMode)
                        .padding(.horizontal, 20)
                        .padding(.bottom, isCompact ? 10 : 14)

                    ModeBar(selectedMode: $selectedMode)
                        .padding(.horizontal, 18)
                }
                .padding(.top, geometry.safeAreaInsets.top + (isCompact ? 8 : 12))
                .padding(.bottom, max(geometry.safeAreaInsets.bottom, isCompact ? 8 : 12))
                .frame(maxWidth: 430)
            }
            .frame(maxWidth: .infinity)
        }
        .preferredColorScheme(.dark)
    }
}

private enum ScannerMode: String, CaseIterable, Identifiable {
    case text
    case object
    case person
    case code
    case archive

    var id: String { rawValue }

    var title: String {
        switch self {
        case .text: "Text"
        case .object: "Object"
        case .person: "Face"
        case .code: "Code"
        case .archive: "Archive"
        }
    }

    var headerTitle: String {
        switch self {
        case .text: "dead note"
        case .object: "empty room"
        case .person: "identity drift"
        case .code: "black code"
        case .archive: "lost files"
        }
    }

    var subtitle: String {
        switch self {
        case .text: "scan text like it owes you silence"
        case .object: "detect objects in low light"
        case .person: "soft profile reading"
        case .code: "qr and barcode extraction"
        case .archive: "pick scans from memory"
        }
    }

    var prompt: String {
        switch self {
        case .text: "hold over paper, label, receipt"
        case .object: "center item in the void"
        case .person: "align face with the pale frame"
        case .code: "keep code flat and still"
        case .archive: "choose an old scan to reopen"
        }
    }

    var insight: String {
        switch self {
        case .text: "OCR ready. Shadow filter will lift low contrast text."
        case .object: "Object model is awake. Background noise suppressed."
        case .person: "Identity scan is local-first. No cloud upload."
        case .code: "Decoder armed for QR, EAN, PDF417, and Data Matrix."
        case .archive: "Recent captures are grouped by type and confidence."
        }
    }

    var systemName: String {
        switch self {
        case .text: "doc.text.viewfinder"
        case .object: "cube.transparent"
        case .person: "person.crop.rectangle"
        case .code: "qrcode.viewfinder"
        case .archive: "tray.full"
        }
    }

    var accent: Color {
        switch self {
        case .text: Color(red: 0.86, green: 0.07, blue: 0.16)
        case .object: Color(red: 0.72, green: 0.73, blue: 0.78)
        case .person: Color(red: 0.60, green: 0.42, blue: 0.88)
        case .code: Color(red: 0.98, green: 0.95, blue: 0.78)
        case .archive: Color(red: 0.38, green: 0.76, blue: 0.72)
        }
    }

    var badge: String {
        switch self {
        case .text: "OCR"
        case .object: "DEPTH"
        case .person: "LOCAL"
        case .code: "DECODE"
        case .archive: "RECENT"
        }
    }

    var metrics: [(String, String)] {
        switch self {
        case .text: [("Clarity", "91%"), ("Mood", "cold"), ("Time", "0.6s")]
        case .object: [("Shape", "88%"), ("Noise", "low"), ("Depth", "2.1m")]
        case .person: [("Face", "1"), ("Privacy", "on"), ("Drift", "mild")]
        case .code: [("Lock", "fast"), ("Format", "QR"), ("Read", "99%")]
        case .archive: [("Items", "24"), ("Saved", "today"), ("Sync", "off")]
        }
    }
}

private struct DeadInsideBackdrop: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.015, green: 0.015, blue: 0.020),
                    Color(red: 0.050, green: 0.044, blue: 0.052),
                    Color(red: 0.010, green: 0.010, blue: 0.014)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(spacing: 5) {
                ForEach(0..<42) { _ in
                    Rectangle()
                        .fill(.white.opacity(0.025))
                        .frame(height: 1)
                }
            }
            .blendMode(.screen)

            RadialGradient(
                colors: [
                    Color(red: 0.70, green: 0.00, blue: 0.07).opacity(0.28),
                    .clear
                ],
                center: .topTrailing,
                startRadius: 18,
                endRadius: 360
            )

            Rectangle()
                .fill(.black.opacity(0.18))
                .ignoresSafeArea()
        }
        .ignoresSafeArea()
    }
}

private struct ScannerHeader: View {
    let mode: ScannerMode

    var body: some View {
        HStack(spacing: 14) {
            HeaderIcon(systemName: "moon.fill", accent: mode.accent)

            VStack(alignment: .leading, spacing: 4) {
                Text("AI Scanner")
                    .font(.system(size: 25, weight: .black, design: .rounded))
                    .textCase(.uppercase)
                Text(mode.headerTitle)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(mode.accent)
            }

            Spacer()

            HeaderIcon(systemName: "gearshape.fill", accent: .white.opacity(0.74))
        }
    }
}

private struct HeaderIcon: View {
    let systemName: String
    let accent: Color

    var body: some View {
        Button(action: {}) {
            Image(systemName: systemName)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(accent)
                .frame(width: 42, height: 42)
        }
        .buttonStyle(.plain)
        .background(.black.opacity(0.44), in: Circle())
        .overlay(Circle().stroke(.white.opacity(0.10), lineWidth: 1))
    }
}

private struct StatusStrip: View {
    let mode: ScannerMode

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "waveform.path.ecg")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(mode.accent)

            Text(mode.subtitle)
                .font(.system(size: 12, weight: .bold))
                .lineLimit(1)
                .minimumScaleFactor(0.78)
                .foregroundStyle(.white.opacity(0.66))

            Spacer()

            Text(mode.badge)
                .font(.system(size: 11, weight: .black))
                .foregroundStyle(.black)
                .padding(.horizontal, 9)
                .padding(.vertical, 5)
                .background(mode.accent, in: Capsule())
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 10)
        .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(.white.opacity(0.08), lineWidth: 1)
        )
    }
}

private struct ScanViewport: View {
    let mode: ScannerMode
    let isCompact: Bool

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.black.opacity(0.50))
                .overlay(
                    CameraTexture(mode: mode)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(mode.accent.opacity(0.35), lineWidth: 1)
                )

            VStack {
                HStack {
                    LiveBadge(mode: mode)
                    Spacer()
                    IconBadge(systemName: mode.systemName)
                }
                .padding(16)

                Spacer()

                ScanFrame(mode: mode)
                    .frame(maxWidth: 252, maxHeight: 252)

                Spacer()

                HStack {
                    ForEach(Array(mode.metrics.enumerated()), id: \.offset) { index, metric in
                        ScanMetric(title: metric.0, value: metric.1)
                        if index < mode.metrics.count - 1 {
                            Spacer()
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
        }
        .aspectRatio(isCompact ? 0.82 : 0.72, contentMode: .fit)
    }
}

private struct CameraTexture: View {
    let mode: ScannerMode

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.025, green: 0.025, blue: 0.030),
                    Color(red: 0.090, green: 0.085, blue: 0.095),
                    Color(red: 0.018, green: 0.018, blue: 0.024)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            textureContent
                .opacity(0.62)

            VStack(spacing: 12) {
                ForEach(0..<14) { line in
                    Rectangle()
                        .fill(line % 4 == 0 ? mode.accent.opacity(0.14) : .white.opacity(0.035))
                        .frame(height: line % 4 == 0 ? 2 : 1)
                }
            }
            .rotationEffect(.degrees(-4))
            .scaleEffect(1.15)

            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [.black.opacity(0.18), .clear, .black.opacity(0.48)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
    }

    @ViewBuilder
    private var textureContent: some View {
        switch mode {
        case .text:
            VStack(alignment: .leading, spacing: 12) {
                ForEach(0..<10) { row in
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(row == 2 ? mode.accent.opacity(0.78) : .white.opacity(0.28))
                        .frame(width: CGFloat(130 + (row % 4) * 38), height: row == 2 ? 10 : 7)
                }
            }
            .padding(38)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        case .object:
            Image(systemName: "cube.transparent")
                .font(.system(size: 118, weight: .light))
                .foregroundStyle(mode.accent.opacity(0.72))
                .shadow(color: mode.accent.opacity(0.28), radius: 18)
        case .person:
            Image(systemName: "person.crop.rectangle")
                .font(.system(size: 120, weight: .light))
                .foregroundStyle(mode.accent.opacity(0.76))
                .shadow(color: mode.accent.opacity(0.30), radius: 18)
        case .code:
            LazyVGrid(columns: Array(repeating: GridItem(.fixed(18), spacing: 7), count: 7), spacing: 7) {
                ForEach(0..<49) { index in
                    Rectangle()
                        .fill((index + index / 7) % 3 == 0 ? mode.accent.opacity(0.86) : .white.opacity(0.16))
                        .frame(width: 18, height: 18)
                }
            }
        case .archive:
            VStack(spacing: 14) {
                ForEach(0..<4) { index in
                    HStack(spacing: 10) {
                        RoundedRectangle(cornerRadius: 5, style: .continuous)
                            .fill(mode.accent.opacity(index == 0 ? 0.70 : 0.24))
                            .frame(width: 42, height: 42)
                        VStack(alignment: .leading, spacing: 7) {
                            RoundedRectangle(cornerRadius: 2, style: .continuous)
                                .fill(.white.opacity(0.34))
                                .frame(width: CGFloat(120 - index * 12), height: 7)
                            RoundedRectangle(cornerRadius: 2, style: .continuous)
                                .fill(.white.opacity(0.16))
                                .frame(width: CGFloat(82 + index * 9), height: 6)
                        }
                    }
                }
            }
        }
    }
}

private struct ScanFrame: View {
    let mode: ScannerMode

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(.white.opacity(0.14), lineWidth: 1)

            CornerMarks()
                .stroke(mode.accent, style: StrokeStyle(lineWidth: 5, lineCap: .square, lineJoin: .miter))
                .shadow(color: mode.accent.opacity(0.48), radius: 14)

            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [.clear, mode.accent.opacity(0.90), .clear],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 3)
                .offset(y: -28)
                .shadow(color: mode.accent.opacity(0.55), radius: 10)

            VStack(spacing: 9) {
                Image(systemName: mode.systemName)
                    .font(.system(size: 27, weight: .bold))
                    .foregroundStyle(mode.accent)
                Text(mode.title.uppercased())
                    .font(.system(size: 19, weight: .black, design: .rounded))
                Text(mode.prompt)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white.opacity(0.58))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .padding(.horizontal, 18)
            }
        }
    }
}

private struct CornerMarks: Shape {
    func path(in rect: CGRect) -> Path {
        let length: CGFloat = 46
        var path = Path()

        path.move(to: CGPoint(x: rect.minX, y: rect.minY + length))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX + length, y: rect.minY))

        path.move(to: CGPoint(x: rect.maxX - length, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + length))

        path.move(to: CGPoint(x: rect.maxX, y: rect.maxY - length))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX - length, y: rect.maxY))

        path.move(to: CGPoint(x: rect.minX + length, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - length))

        return path
    }
}

private struct AnalysisPanel: View {
    let mode: ScannerMode

    var body: some View {
        HStack(spacing: 13) {
            ZStack {
                Rectangle()
                    .fill(mode.accent.opacity(0.16))
                    .frame(width: 52, height: 52)
                Image(systemName: "brain.head.profile")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(mode.accent)
            }
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text("AI INSIGHT")
                        .font(.system(size: 12, weight: .black))
                        .foregroundStyle(.white.opacity(0.48))
                    Spacer()
                    Circle()
                        .fill(mode.accent)
                        .frame(width: 7, height: 7)
                    Text("AWAKE")
                        .font(.system(size: 10, weight: .black))
                        .foregroundStyle(mode.accent)
                }

                Text(mode.insight)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white.opacity(0.88))
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .background(.black.opacity(0.40), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(mode.accent.opacity(0.24), lineWidth: 1)
        )
    }
}

private struct ModeBar: View {
    @Binding var selectedMode: ScannerMode

    var body: some View {
        HStack(spacing: 8) {
            ForEach(ScannerMode.allCases) { mode in
                ModeButton(mode: mode, isSelected: mode == selectedMode) {
                    withAnimation(.spring(response: 0.25, dampingFraction: 0.78)) {
                        selectedMode = mode
                    }
                }
            }
        }
        .padding(8)
        .background(.black.opacity(0.52), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(.white.opacity(0.08), lineWidth: 1)
        )
    }
}

private struct ModeButton: View {
    let mode: ScannerMode
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: mode.systemName)
                    .font(.system(size: 17, weight: .bold))
                Text(mode.title)
                    .font(.system(size: 9, weight: .black))
                    .lineLimit(1)
                    .minimumScaleFactor(0.65)
            }
            .foregroundStyle(isSelected ? mode.accent : .white.opacity(0.46))
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                RoundedRectangle(cornerRadius: 7, style: .continuous)
                    .fill(isSelected ? mode.accent.opacity(0.13) : .clear)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 7, style: .continuous)
                    .stroke(isSelected ? mode.accent.opacity(0.42) : .clear, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct LiveBadge: View {
    let mode: ScannerMode

    var body: some View {
        HStack(spacing: 7) {
            Circle()
                .fill(mode.accent)
                .frame(width: 8, height: 8)
            Text("LIVE")
                .font(.system(size: 11, weight: .black))
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 8)
        .background(.black.opacity(0.50), in: Capsule())
        .overlay(Capsule().stroke(mode.accent.opacity(0.25), lineWidth: 1))
    }
}

private struct IconBadge: View {
    let systemName: String

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 16, weight: .bold))
            .frame(width: 36, height: 36)
            .background(.black.opacity(0.50), in: Circle())
            .overlay(Circle().stroke(.white.opacity(0.10), lineWidth: 1))
    }
}

private struct ScanMetric: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.system(size: 9, weight: .black))
                .foregroundStyle(.white.opacity(0.40))
            Text(value)
                .font(.system(size: 15, weight: .black, design: .rounded))
                .lineLimit(1)
                .minimumScaleFactor(0.76)
        }
        .frame(minWidth: 62, alignment: .leading)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            PhonePreview(name: "iPhone SE", width: 375, height: 667)
            PhonePreview(name: "iPhone 15", width: 393, height: 852)
            PhonePreview(name: "iPhone 15 Plus", width: 430, height: 932)
            PhonePreview(name: "iPhone 15 Pro Max", width: 430, height: 932)
        }
    }
}

private struct PhonePreview: View {
    let name: String
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        ContentView()
            .frame(width: width, height: height)
            .clipShape(RoundedRectangle(cornerRadius: 44, style: .continuous))
            .previewLayout(.fixed(width: width, height: height))
            .previewDisplayName(name)
            .environment(\.horizontalSizeClass, .compact)
            .environment(\.verticalSizeClass, .regular)
    }
}
