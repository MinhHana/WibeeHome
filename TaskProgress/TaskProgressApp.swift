//
//  TaskProgressApp.swift
//  TaskProgress
//
//  Điểm khởi đầu của ứng dụng quản lý tiến độ công việc.
//

import SwiftUI

@main
struct TaskProgressApp: App {
    @StateObject private var store = TaskStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            TaskListView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(TaskStore())
}
