#!/usr/bin/env python3
"""Python runner and input validator for agr-ghg-inventory-scope-1-2-3."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "390",
  "slug": "agr-ghg-inventory-scope-1-2-3",
  "title": "Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1",
  "description": "Hướng dẫn thiết lập ranh giới tổ chức, nhận diện nguồn phát thải trực tiếp và gián tiếp (Scope 1, 2, 3), thu thập dữ liệu hoạt động, áp dụng hệ số phát thải chính thức và lập Báo cáo kiểm kê khí nhà kính theo ISO 14064-1:2018 và Nghị định 06/2022/NĐ-CP.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Ranh giới tổ chức & năm cơ sở",
      "detail": "Sơ đồ các nhà máy, trang trại, văn phòng thuộc quyền kiểm soát hoạt động hoặc kiểm soát tài chính; chọn năm cơ sở (Base Year)."
    },
    {
      "field": "Dữ liệu Scope 1 (Trực tiếp)",
      "detail": "Hóa đơn nhiên liệu đốt cố định (than, dầu DO/FO, gas LPG, củi/biomass), nhiên liệu xe công ty (xăng, dầu diesel), lượng nạp bổ sung môi chất lạnh (R22, R410A, R134a), lượng phân bón/nước thải xử lý kỵ khí."
    },
    {
      "field": "Dữ liệu Scope 2 (Gián tiếp năng lượng)",
      "detail": "Hóa đơn tiền điện lưới quốc gia (kWh) hàng tháng của tất cả đồng hồ điện và lượng hơi nóng/khí nén mua ngoài (nếu có)."
    },
    {
      "field": "Dữ liệu Scope 3 (Chuỗi giá trị)",
      "detail": "Dữ liệu nguyên vật liệu mua vào, vận tải thuê ngoài (tấn-km), xử lý chất thải rắn, đi lại nhân viên và sử dụng/thải bỏ sản phẩm (tùy mức độ trọng yếu)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định ranh giới tổ chức (Organizational) và ranh giới báo cáo (Reporting)",
      "actions": [
        "Lựa chọn phương pháp hợp nhất ranh giới tổ chức: Kiểm soát hoạt động (Operational Control - phổ biến nhất) hoặc Tỷ lệ vốn góp (Equity Share).",
        "Phân loại nguồn phát thải theo 3 Scope (GHG Protocol) hoặc 6 Danh mục (Category 1-6 theo ISO 14064-1:2018) và lập tiêu chí đánh giá tính trọng yếu cho phát thải gián tiếp Scope 3."
      ]
    },
    {
      "stepTitle": "Thu thập Dữ liệu hoạt động (Activity Data - AD) và kiểm soát chất lượng",
      "actions": [
        "Thu thập hóa đơn, phiếu xuất kho nhiên liệu, hóa đơn điện, biên bản nạp gas máy lạnh và nhật ký vận hành lò hơi/hệ thống xử lý nước thải trong đủ 12 tháng.",
        "Quy đổi toàn bộ dữ liệu về đơn vị chuẩn (lít, kg, tấn, kWh, m3) và gắn mã mức độ tin cậy của dữ liệu (hóa đơn đo đếm trực tiếp hay ước tính)."
      ]
    },
    {
      "stepTitle": "Tra cứu Hệ số phát thải (Emission Factor - EF) và tính toán CO2tđ",
      "actions": [
        "Áp dụng hệ số phát thải lưới điện Việt Nam mới nhất do Bộ TN&MT công bố (tấn CO2/MWh) cho Scope 2, và hệ số IPCC 2006/2019 (hoặc Quyết định 2626/QĐ-BTNMT) cho nhiên liệu đốt Scope 1.",
        "Áp dụng chỉ số Tiềm năng nóng lên toàn cầu (GWP - Global Warming Potential) từ báo cáo AR5 hoặc AR6 của IPCC để quy đổi CH4, N2O và các khí HFCs sang tấn CO2 tương đương (tCO2e)."
      ]
    },
    {
      "stepTitle": "Đánh giá độ không chắc chắn (Uncertainty) và xử lý phát thải sinh học",
      "actions": [
        "Tách riêng phần phát thải CO2 từ đốt sinh khối/biomass (trấu, mùn cưa, củi) để báo cáo ở mục riêng (Biogenic CO2) theo ISO 14064-1, chỉ tính CH4 và N2O từ đốt sinh khối vào tổng Scope 1.",
        "Đánh giá sai số của thiết bị đo và hệ số phát thải để tính độ không chắc chắn tổng thể của báo cáo."
      ]
    },
    {
      "stepTitle": "Lập Báo cáo kiểm kê KNK và chuẩn bị thẩm định (Verification)",
      "actions": [
        "Soạn Báo cáo kiểm kê KNK theo cấu trúc ISO 14064-1:2018 (hoặc Mẫu 06 Phụ lục II Nghị định 06/2022/NĐ-CP nếu nộp cổng quốc gia).",
        "Lưu trữ toàn bộ file Excel tính toán (GHG Inventory Workbook) kèm hóa đơn gốc thành bộ hồ sơ MRV để đơn vị thẩm định độc lập kiểm tra."
      ]
    }
  ],
  "rules": [
    "Công thức cốt lõi: `Phát thải (tCO2e) = Dữ liệu hoạt động (AD) x Hệ số phát thải (EF) x GWP`.",
    "Quy tắc tính Scope 2 (Điện lưới): `tCO2e_Scope2 = Điện năng tiêu thụ (MWh) x Hệ số phát thải lưới điện Việt Nam (tCO2/MWh)` (tham chiếu công bố hàng năm của Cục Biến đổi khí hậu - Bộ TN&MT, khoảng ~0.65 - 0.72 tCO2/MWh tùy năm).",
    "Xử lý đốt sinh khối (Biomass): Theo ISO 14064-1:2018 và GHG Protocol, phát thải CO2 từ đốt nhiên liệu sinh học tái tạo (trấu, viên nén gỗ, biogas) bằng 0 trong tổng Scope 1 (nhưng phải báo cáo riêng dòng Biogenic CO2); phần CH4 và N2O vẫn phải tính vào Scope 1."
  ],
  "pitfalls": [
    "Cộng nhầm phát thải CO2 từ đốt trấu/củi (Biomass) vào thẳng Scope 1 làm tăng vọt tổng phát thải, hoặc bỏ quên luôn cả CH4/N2O của lò đốt biomass.",
    "Bỏ sót lượng gas lạnh (HFCs) nạp bù cho điều hòa, kho lạnh công nghiệp dù gas lạnh có GWP rất cao (ví dụ R404A có GWP gần 3.922 lần CO2).",
    "Dùng hệ số phát thải lưới điện của nước ngoài (như Mỹ/EU) thay vì hệ số lưới điện Việt Nam do Bộ TN&MT công bố."
  ],
  "checklist": [
    "Bảng tính Kiểm kê KNK (GHG Calculation Workbook) tách rõ Scope 1, Scope 2 và các hạng mục Scope 3 trọng yếu",
    "Báo cáo Kiểm kê khí nhà kính chuẩn ISO 14064-1:2018 / Nghị định 06/2022/NĐ-CP",
    "Bảng tổng hợp Hệ số phát thải (EF) và GWP kèm nguồn trích dẫn chính thức",
    "Checklist hồ sơ minh chứng (Activity Data Evidence) phục vụ thẩm định bên thứ ba"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
