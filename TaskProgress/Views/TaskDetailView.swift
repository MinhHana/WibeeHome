//
//  TaskDetailView.swift
//  TaskProgress
//
//  Màn hình chi tiết: thanh tiến độ tổng và timeline dọc liệt kê từng bước
//  kèm trạng thái (đã hoàn thành / chưa hoàn thành / đang ưu tiên) và mô tả.
//

import SwiftUI

struct TaskDetailView: View {
    @EnvironmentObject private var store: TaskStore
    let taskID: UUID

    private var task: WorkTask? {
        store.tasks.first(where: { $0.id == taskID })
    }

    var body: some View {
        Group {
            if let task {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header(for: task)
                        timeline(for: task)
                    }
                    .padding()
                }
                .navigationTitle(task.title)
                .navigationBarTitleDisplayMode(.inline)
            } else {
                ContentUnavailableView("Không tìm thấy công việc",
                                       systemImage: "exclamationmark.triangle")
            }
        }
    }

    // Header: mô tả, hạn hoàn thành, thanh tiến độ tổng và số liệu.
    private func header(for task: WorkTask) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            if !task.note.isEmpty {
                Text(task.note)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            HStack {
                Label("Hạn hoàn thành", systemImage: "calendar")
                    .font(.subheadline)
                Spacer()
                Text(task.dueDate, format: .dateTime.day().month().year())
                    .font(.subheadline.weight(.semibold))
            }

            HStack {
                Text("Tiến độ tổng")
                    .font(.subheadline)
                Spacer()
                Text("\(task.progressPercent)% (\(task.completedCount)/\(task.steps.count))")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(task.progress == 1 ? .green : .orange)
            }

            ProgressBarView(progress: task.progress,
                            height: 12,
                            tint: task.progress == 1 ? .green : .orange)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
    }

    // Timeline dọc các bước.
    private func timeline(for task: WorkTask) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Chi tiết tiến trình")
                .font(.title3.weight(.bold))
                .padding(.bottom, 8)

            ForEach(Array(task.steps.enumerated()), id: \.element.id) { index, step in
                TimelineRowView(step: step,
                                isFirst: index == 0,
                                isLast: index == task.steps.count - 1)
                    .contextMenu {
                        statusMenu(for: step)
                    }
            }
        }
    }

    @ViewBuilder
    private func statusMenu(for step: TaskStep) -> some View {
        ForEach(StepStatus.allCases) { status in
            Button {
                store.updateStepStatus(taskID: taskID, stepID: step.id, to: status)
            } label: {
                Label(status.title, systemImage: status.systemImage)
            }
        }
    }
}

#Preview {
    let store = TaskStore()
    return NavigationStack {
        TaskDetailView(taskID: store.tasks[0].id)
            .environmentObject(store)
    }
}
