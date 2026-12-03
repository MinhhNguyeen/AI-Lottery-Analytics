# Ghi chú học tập M0

Tài liệu này ghi lại các khái niệm, trade-off (đánh đổi kỹ thuật) và bài học triển khai của project. M0 tập trung vào môi trường Python, quản lý dependency, kiểm tra chất lượng và quy trình Git.

## Python interpreter và virtual environment

Python interpreter là chương trình thực thi mã Python. Virtual environment (môi trường ảo) là môi trường riêng của project, giúp dependency của project không làm thay đổi Python hệ thống hoặc project khác.

`uv python install 3.13` cài runtime Python do uv quản lý. `uv sync` tạo `.venv` trong project và đồng bộ dependency từ `pyproject.toml` cùng `uv.lock`. File `.python-version` chọn phiên bản Python mặc định cho các lệnh uv trong repository. Trên Windows, interpreter của môi trường này thường ở `.venv\Scripts\python.exe`.

`uv run pytest` chạy pytest trong môi trường project. Cách này không yêu cầu bật môi trường bằng tay và giúp lệnh dùng dependency đã khai báo cho repository.

## Dependency groups và lockfile

`pyproject.toml` mô tả metadata, yêu cầu Python, dependency và cấu hình công cụ. Nhóm `[dependency-groups].dev` chứa công cụ chỉ cần trong phát triển như pytest, Ruff, mypy và pre-commit; dependency runtime được tách riêng.

`uv.lock` lưu kết quả giải quyết dependency cụ thể, gồm phiên bản và thông tin nguồn cần thiết. `uv sync` dùng lockfile để đồng bộ môi trường; chỉ thay đổi lockfile khi dependency hoặc metadata cần được giải quyết lại.

## Các lớp kiểm tra chất lượng

- **Ruff format:** định dạng lại Python và có thể thay đổi file. Dùng `uv run ruff format .` khi chủ động muốn format.
- **Ruff format check:** `uv run ruff format --check .` chỉ báo file cần định dạng, không sửa file.
- **Ruff lint:** `uv run ruff check .` phát hiện lỗi lint/style đã cấu hình.
- **mypy:** `uv run mypy` phân tích kiểu tĩnh mà không chạy chương trình như một test.
- **pytest:** `uv run pytest` chạy test để xác minh hành vi.
- **pre-commit:** chạy các hook đã cấu hình trước commit. Hook có thể lọc file theo loại; ví dụ Ruff/mypy chỉ nhận file Python/pyi.

`pre-commit run --all-files` chọn file Git đang theo dõi. Với file mới chưa được track/stage, truyền danh sách rõ ràng qua `pre-commit run --files <paths>`. Không cần stage file chỉ để chạy kiểm tra.

## Git ignore và review

`.gitignore` loại file local/generated khỏi Git; pattern nên giới hạn đúng thư mục artifact để không che mã nguồn hoặc test fixture. Dùng `git check-ignore -v --no-index <path>` để xem rule nào khớp; file không mong muốn bị ignore thì không được xuất hiện trong kết quả.

Trước khi thay đổi hoặc chuẩn bị commit, xem branch và working tree bằng `git status --short --branch`, sau đó đọc diff bằng `git diff`. Mỗi thay đổi nên có phạm vi rõ ràng, kiểm tra phù hợp và được review trước khi commit.
