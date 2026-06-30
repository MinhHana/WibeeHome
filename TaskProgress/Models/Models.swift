//
//  Models.swift
//  TaskProgress
//
//  Mô hình dữ liệu cho ứng dụng quản lý tiến độ công việc.
//

import Foundation
import SwiftUI

/// Trạng thái của một bước (step) trong timeline của công việc.
enum StepStatus: String, Codable, CaseIterable, Identifiable {
    case completed       // Đã hoàn thành
    case inProgress      // Đang ưu tiên / đang làm
    case notStarted      // Chưa hoàn thành

    var id: String { rawValue }

    /// Nhãn tiếng Việt hiển thị trên giao diện.
    var title: String {
        switch self {
        case .completed:  return "Đã hoàn thành"
        case .inProgress: return "Đang ưu tiên"
        case .notStarted: return "Chưa hoàn thành"
        }
    }

    /// Tên biểu tượng SF Symbols tương ứng với trạng thái.
    var systemImage: String {
        switch self {
        case .completed:  return "checkmark.circle.fill"
        case .inProgress: return "flame.fill"
        case .notStarted: return "circle"
        }
    }

    /// Màu sắc đại diện cho trạng thái.
    var color: Color {
        switch self {
        case .completed:  return .green
        case .inProgress: return .orange
        case .notStarted: return .gray
        }
    }
}

/// Một bước cụ thể trong tiến trình của một công việc.
struct TaskStep: Identifiable, Codable, Hashable {
    var id: UUID
    var title: String
    var detail: String
    var status: StepStatus
    var date: Date

    init(id: UUID = UUID(),
         title: String,
         detail: String,
         status: StepStatus,
         date: Date) {
        self.id = id
        self.title = title
        self.detail = detail
        self.status = status
        self.date = date
    }
}

/// Một công việc (đầu mục lớn) gồm nhiều bước.
struct WorkTask: Identifiable, Codable, Hashable {
    var id: UUID
    var title: String
    var note: String
    var dueDate: Date
    var steps: [TaskStep]

    init(id: UUID = UUID(),
         title: String,
         note: String,
         dueDate: Date,
         steps: [TaskStep]) {
        self.id = id
        self.title = title
        self.note = note
        self.dueDate = dueDate
        self.steps = steps
    }

    /// Tỉ lệ hoàn thành (0.0 ... 1.0) tính theo số bước đã hoàn thành.
    var progress: Double {
        guard !steps.isEmpty else { return 0 }
        let done = steps.filter { $0.status == .completed }.count
        return Double(done) / Double(steps.count)
    }

    /// Phần trăm hoàn thành dạng số nguyên (0 ... 100).
    var progressPercent: Int {
        Int((progress * 100).rounded())
    }

    /// Số bước đã hoàn thành.
    var completedCount: Int {
        steps.filter { $0.status == .completed }.count
    }
}
