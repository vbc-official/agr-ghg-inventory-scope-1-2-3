#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="390"
SKILL_SLUG="agr-ghg-inventory-scope-1-2-3"
REPO_URL="https://github.com/vbc-official/agr-ghg-inventory-scope-1-2-3.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Ranh giới tổ chức & năm cơ sở" "Sơ đồ các nhà máy, trang trại, văn phòng thuộc quyền kiểm soát hoạt động hoặc kiểm soát tài chính; chọn năm cơ sở (Base Year)."
  printf '  - %s: %s\n' "Dữ liệu Scope 1 (Trực tiếp)" "Hóa đơn nhiên liệu đốt cố định (than, dầu DO/FO, gas LPG, củi/biomass), nhiên liệu xe công ty (xăng, dầu diesel), lượng nạp bổ sung môi chất lạnh (R22, R410A, R134a), lượng phân bón/nước thải xử lý kỵ khí."
  printf '  - %s: %s\n' "Dữ liệu Scope 2 (Gián tiếp năng lượng)" "Hóa đơn tiền điện lưới quốc gia (kWh) hàng tháng của tất cả đồng hồ điện và lượng hơi nóng/khí nén mua ngoài (nếu có)."
  printf '  - %s: %s\n' "Dữ liệu Scope 3 (Chuỗi giá trị)" "Dữ liệu nguyên vật liệu mua vào, vận tải thuê ngoài (tấn-km), xử lý chất thải rắn, đi lại nhân viên và sử dụng/thải bỏ sản phẩm (tùy mức độ trọng yếu)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính Kiểm kê KNK (GHG Calculation Workbook) tách rõ Scope 1, Scope 2 và các hạng mục Scope 3 trọng yếu"
  printf '%s\n' "2. [ ] Báo cáo Kiểm kê khí nhà kính chuẩn ISO 14064-1:2018 / Nghị định 06/2022/NĐ-CP"
  printf '%s\n' "3. [ ] Bảng tổng hợp Hệ số phát thải (EF) và GWP kèm nguồn trích dẫn chính thức"
  printf '%s\n' "4. [ ] Checklist hồ sơ minh chứng (Activity Data Evidence) phục vụ thẩm định bên thứ ba"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
