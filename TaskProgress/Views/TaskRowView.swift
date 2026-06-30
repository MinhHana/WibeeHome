//
//  TaskRowView.swift
//  TaskProgress
//
//  Một dòng trong danh sách công việc: tên, thời gian hoàn thành và thanh tiến độ.
//

import SwiftUI

struct TaskRowView: View {
    let task: WorkTask

    private var tint: Color {
        switch task.progress {
        case 1.0:        return .green
        case 0.0:        return .gray
        default:         return .orange
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(task.title)
                    .font(.headline)
                Spacer()
                Text("\(task.progressPercent)%")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(tint)
            }

            if !task.note.isEmpty {
                Text(task.note)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            ProgressBarView(progress: task.progress, tint: tint)

            HStack(spacing: 12) {
                Label("Hạn: \(task.dueDate, format: .dateTime.day().month().year())",
                      systemImage: "calendar")
                Spacer()
                Label("\(task.completedCount)/\(task.steps.count) bước",
                      systemImage: "checklist")
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    List {
        TaskRowView(task: TaskStore.sampleTasks[0])
        TaskRowView(task: TaskStore.sampleTasks[1])
        TaskRowView(task: TaskStore.sampleTasks[2])
    }
}
