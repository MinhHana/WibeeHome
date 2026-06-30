//
//  TimelineRowView.swift
//  TaskProgress
//
//  Một dòng trong timeline dọc: node trạng thái + đường nối dọc + nội dung chi tiết.
//

import SwiftUI

struct TimelineRowView: View {
    let step: TaskStep
    /// Là phần tử đầu tiên trong timeline (ẩn đoạn nối phía trên).
    let isFirst: Bool
    /// Là phần tử cuối cùng trong timeline (ẩn đoạn nối phía dưới).
    let isLast: Bool

    private let nodeSize: CGFloat = 28
    private let lineWidth: CGFloat = 2

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            timelineColumn
            content
        }
    }

    // Cột bên trái: đường nối dọc và node tròn theo trạng thái.
    private var timelineColumn: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(isFirst ? Color.clear : Color.gray.opacity(0.3))
                .frame(width: lineWidth, height: 8)

            ZStack {
                Circle()
                    .fill(step.status.color.opacity(0.15))
                    .frame(width: nodeSize, height: nodeSize)
                Image(systemName: step.status.systemImage)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(step.status.color)
            }

            Rectangle()
                .fill(isLast ? Color.clear : Color.gray.opacity(0.3))
                .frame(width: lineWidth)
                .frame(maxHeight: .infinity)
        }
        .frame(width: nodeSize)
    }

    // Phần nội dung bên phải: tiêu đề, badge trạng thái, mô tả và ngày.
    private var content: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(step.title)
                    .font(.headline)
                Spacer()
                statusBadge
            }

            Text(step.detail)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Label(step.date.formatted(.dateTime.day().month().year()),
                  systemImage: "clock")
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(step.status.color.opacity(0.4), lineWidth: 1)
        )
        .padding(.bottom, 10)
    }

    private var statusBadge: some View {
        Text(step.status.title)
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(step.status.color.opacity(0.15), in: Capsule())
            .foregroundStyle(step.status.color)
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 0) {
            let steps = TaskStore.sampleTasks[0].steps
            ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                TimelineRowView(step: step,
                                isFirst: index == 0,
                                isLast: index == steps.count - 1)
            }
        }
        .padding()
    }
}
