//
//  TaskStore.swift
//  TaskProgress
//
//  Nguồn dữ liệu trung tâm cho ứng dụng. Lưu/đọc danh sách công việc dưới
//  dạng JSON trong thư mục Documents. Khi chưa có dữ liệu, nạp dữ liệu mẫu.
//

import Foundation
import Combine

final class TaskStore: ObservableObject {
    @Published var tasks: [WorkTask] {
        didSet { save() }
    }

    private let fileName = "tasks.json"

    private var fileURL: URL {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return dir.appendingPathComponent(fileName)
    }

    init() {
        if let loaded = TaskStore.load(from: fileURL) {
            self.tasks = loaded
        } else {
            self.tasks = TaskStore.sampleTasks
        }
    }

    /// Cập nhật trạng thái của một bước trong một công việc.
    func updateStepStatus(taskID: UUID, stepID: UUID, to status: StepStatus) {
        guard let tIdx = tasks.firstIndex(where: { $0.id == taskID }),
              let sIdx = tasks[tIdx].steps.firstIndex(where: { $0.id == stepID }) else { return }
        tasks[tIdx].steps[sIdx].status = status
    }

    // MARK: - Persistence

    private func save() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let data = try encoder.encode(tasks)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            print("Không thể lưu dữ liệu: \(error)")
        }
    }

    private static func load(from url: URL) -> [WorkTask]? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode([WorkTask].self, from: data)
    }
}

// MARK: - Dữ liệu mẫu

extension TaskStore {
    static var sampleTasks: [WorkTask] {
        let cal = Calendar.current
        let now = Date()

        func day(_ offset: Int) -> Date {
            cal.date(byAdding: .day, value: offset, to: now) ?? now
        }

        return [
            WorkTask(
                title: "Thiết kế ứng dụng di động",
                note: "Dự án thiết kế UI/UX cho app thương mại điện tử",
                dueDate: day(14),
                steps: [
                    TaskStep(title: "Khảo sát yêu cầu",
                             detail: "Phỏng vấn khách hàng, tổng hợp yêu cầu và phạm vi dự án.",
                             status: .completed, date: day(-7)),
                    TaskStep(title: "Wireframe",
                             detail: "Phác thảo bố cục các màn hình chính và luồng người dùng.",
                             status: .completed, date: day(-4)),
                    TaskStep(title: "Thiết kế giao diện chi tiết",
                             detail: "Hoàn thiện màu sắc, typography và component theo hệ thống thiết kế.",
                             status: .inProgress, date: day(1)),
                    TaskStep(title: "Bàn giao & nghiệm thu",
                             detail: "Xuất file thiết kế, viết tài liệu và bàn giao cho team phát triển.",
                             status: .notStarted, date: day(12))
                ]
            ),
            WorkTask(
                title: "Phát triển backend API",
                note: "Xây dựng hệ thống API cho ứng dụng",
                dueDate: day(21),
                steps: [
                    TaskStep(title: "Thiết kế cơ sở dữ liệu",
                             detail: "Mô hình hóa bảng dữ liệu, quan hệ và chỉ mục.",
                             status: .completed, date: day(-3)),
                    TaskStep(title: "Xây dựng xác thực",
                             detail: "Triển khai đăng nhập, đăng ký và phân quyền bằng JWT.",
                             status: .inProgress, date: day(2)),
                    TaskStep(title: "API nghiệp vụ",
                             detail: "Viết các endpoint cho sản phẩm, đơn hàng và thanh toán.",
                             status: .notStarted, date: day(10)),
                    TaskStep(title: "Kiểm thử & triển khai",
                             detail: "Viết unit test, kiểm thử tích hợp và deploy lên môi trường staging.",
                             status: .notStarted, date: day(18))
                ]
            ),
            WorkTask(
                title: "Chiến dịch marketing ra mắt",
                note: "Kế hoạch truyền thông cho lần ra mắt sản phẩm",
                dueDate: day(30),
                steps: [
                    TaskStep(title: "Xác định đối tượng",
                             detail: "Phân tích chân dung khách hàng mục tiêu và kênh tiếp cận.",
                             status: .completed, date: day(-2)),
                    TaskStep(title: "Sản xuất nội dung",
                             detail: "Viết bài, thiết kế hình ảnh và video quảng cáo.",
                             status: .notStarted, date: day(8)),
                    TaskStep(title: "Chạy quảng cáo",
                             detail: "Triển khai quảng cáo trên các nền tảng và theo dõi hiệu quả.",
                             status: .notStarted, date: day(20))
                ]
            )
        ]
    }
}
