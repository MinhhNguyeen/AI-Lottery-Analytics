# AI Lottery Analytics

An educational, local-first analytics project for studying permitted public historical lottery data.

## Project status

This repository is in Milestone 0: project foundation. Data sources, database integrations, machine learning, applications, and infrastructure are intentionally deferred until their milestones and implementation approvals.

## Yêu cầu môi trường

- Python 3.13 (được `uv` quản lý riêng cho project)
- [uv](https://docs.astral.sh/uv/)

## Cài đặt

```powershell
uv python install 3.13
uv sync
```

`uv sync` tạo môi trường project trong `.venv`, cài package hiện tại cùng nhóm dependency phát triển `dev`, và đồng bộ phiên bản theo `uv.lock`. Lệnh này không thay đổi Python hệ thống. `uv run <command>` chạy lệnh bằng môi trường của project mà không cần kích hoạt thủ công `.venv`.

Các dependency phát triển được khai báo trong nhóm `[dependency-groups].dev` của `pyproject.toml`; dependency runtime sẽ được khai báo riêng khi ứng dụng thực sự cần chúng. `uv.lock` lưu phiên bản dependency đã giải quyết để các lần cài đặt có thể tái lập.

## Lệnh phát triển

Các lệnh sau chạy trực tiếp được trong PowerShell trên Windows:

```powershell
uv run ruff format .          # Format: sửa định dạng file
uv run ruff format --check .  # Chỉ kiểm tra định dạng
uv run ruff check .
uv run mypy
uv run pytest
uv run pre-commit run --all-files
```

`ruff format` có thể sửa file; `ruff format --check` chỉ kiểm tra. Ruff lint tìm lỗi về code/style, mypy kiểm tra kiểu tĩnh, còn pytest chạy test. `pre-commit run --all-files` chạy hook trên file Git đang theo dõi. Để kiểm tra cả file mới chưa được stage, dùng:

```powershell
$projectFiles = @(git ls-files --cached --others --exclude-standard)
uv run pre-commit run --files $projectFiles
```

Để cài Git hook chạy pre-commit khi commit:

```powershell
uv run pre-commit install
```

## Quy trình Git

Trước khi bắt đầu thay đổi, xem branch và trạng thái working tree bằng `git status --short --branch`. Làm việc trên branch phù hợp, xem diff bằng `git diff`, chạy kiểm tra liên quan rồi mới chuẩn bị thay đổi để commit. Không commit hoặc push nếu chưa được phê duyệt.

## Project scope

The project will remain a modular monolith with a reusable `ai_lottery_analytics` Python package. Core domain and analytics logic will remain independent of infrastructure implementations.

Future FastAPI and Streamlit entry points will live under `apps/`, outside the core package.

## Documentation

- [Architecture](docs/architecture/README.md)
- [Learning notes](docs/learning/README.md)

## Scientific and safety boundaries

- The project does not recommend numbers or betting decisions.
- Historical frequencies do not establish predictive ability.
- Implementation begins only with verified sources and appropriate licenses.