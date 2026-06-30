//
//  TaskListView.swift
//  TaskProgress
//
//  Màn hình chính: liệt kê các công việc kèm thanh tiến độ ngang.
//

import SwiftUI

struct TaskListView: View {
    @EnvironmentObject private var store: TaskStore

    var body: some View {
        List {
            ForEach(store.tasks) { task in
                NavigationLink(value: task.id) {
                    TaskRowView(task: task)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Tiến độ công việc")
        .navigationDestination(for: UUID.self) { taskID in
            if let task = store.tasks.first(where: { $0.id == taskID }) {
                TaskDetailView(taskID: task.id)
            } else {
                Text("Không tìm thấy công việc")
            }
        }
        .overlay {
            if store.tasks.isEmpty {
                ContentUnavailableView("Chưa có công việc",
                                       systemImage: "tray",
                                       description: Text("Danh sách công việc đang trống."))
            }
        }
    }
}

#Preview {
    NavigationStack {
        TaskListView()
            .environmentObject(TaskStore())
    }
}
