//
//  ProgressBarView.swift
//  TaskProgress
//
//  Thanh tiến độ ngang thể hiện tỉ lệ hoàn thành của một công việc.
//

import SwiftUI

struct ProgressBarView: View {
    /// Tỉ lệ hoàn thành (0.0 ... 1.0).
    let progress: Double
    var height: CGFloat = 10
    var tint: Color = .accentColor

    private var clamped: Double { min(max(progress, 0), 1) }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.gray.opacity(0.2))
                Capsule()
                    .fill(tint)
                    .frame(width: geo.size.width * clamped)
                    .animation(.easeInOut(duration: 0.3), value: clamped)
            }
        }
        .frame(height: height)
        .accessibilityElement()
        .accessibilityLabel("Tiến độ")
        .accessibilityValue("\(Int((clamped * 100).rounded())) phần trăm")
    }
}

#Preview {
    VStack(spacing: 20) {
        ProgressBarView(progress: 0.0)
        ProgressBarView(progress: 0.35, tint: .orange)
        ProgressBarView(progress: 0.75, tint: .green)
        ProgressBarView(progress: 1.0, tint: .blue)
    }
    .padding()
}
