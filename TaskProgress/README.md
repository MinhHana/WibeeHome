# Tiến độ công việc (TaskProgress)

Ứng dụng iOS (SwiftUI) quản lý tiến độ công việc.

## Tính năng

- **Danh sách công việc**: mỗi công việc hiển thị tên, hạn hoàn thành và một **thanh tiến độ ngang** thể hiện phần trăm hoàn thành.
- **Chi tiết công việc**: nhấn vào một công việc để mở **timeline dọc** liệt kê từng bước cụ thể, kèm:
  - Trạng thái: **Đã hoàn thành**, **Đang ưu tiên**, **Chưa hoàn thành** (có màu và biểu tượng riêng).
  - Mô tả chi tiết của từng bước và ngày dự kiến.
  - Nhấn giữ (context menu) một bước để đổi trạng thái; tiến độ tổng tự cập nhật.
- **Lưu trữ**: dữ liệu được lưu dưới dạng JSON trong thư mục Documents của ứng dụng. Lần chạy đầu sẽ nạp dữ liệu mẫu.

## Cấu trúc thư mục

```
TaskProgress/
├── TaskProgressApp.swift        # @main, ContentView (NavigationStack)
├── Models/
│   └── Models.swift             # WorkTask, TaskStep, StepStatus
├── Store/
│   └── TaskStore.swift          # ObservableObject + dữ liệu mẫu + lưu/đọc JSON
├── Views/
│   ├── ProgressBarView.swift    # Thanh tiến độ ngang
│   ├── TaskRowView.swift        # Dòng trong danh sách
│   ├── TaskListView.swift       # Màn hình danh sách
│   ├── TimelineRowView.swift    # Một node trong timeline dọc
│   └── TaskDetailView.swift     # Màn hình chi tiết (timeline dọc)
├── project.yml                  # Cấu hình XcodeGen
└── README.md
```

## Build & chạy (trên macOS có Xcode)

### Cách 1 — Dùng XcodeGen (khuyến nghị)

```bash
brew install xcodegen          # nếu chưa cài
cd TaskProgress
xcodegen generate              # tạo TaskProgress.xcodeproj
open TaskProgress.xcodeproj
```

Chọn simulator iPhone (iOS 17+) rồi nhấn **Run** (⌘R).

### Cách 2 — Tạo project SwiftUI thủ công

1. Trong Xcode: **File ▸ New ▸ Project ▸ App**, chọn Interface = **SwiftUI**, Language = **Swift**.
2. Xóa file `ContentView.swift` mặc định.
3. Kéo toàn bộ các file `.swift` trong thư mục này vào project (đảm bảo tick "Copy items if needed" và thêm vào target).
4. Nhấn **Run**.

## Yêu cầu

- Xcode 15 trở lên, iOS 17.0+.
