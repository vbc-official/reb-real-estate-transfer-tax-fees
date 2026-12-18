#!/usr/bin/env python3
"""Python runner and input validator for reb-real-estate-transfer-tax-fees."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "329",
  "slug": "reb-real-estate-transfer-tax-fees",
  "title": "Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS",
  "description": "Tính toán chính xác các khoản thuế, phí, lệ phí khi chuyển nhượng, tặng cho, thừa kế bất động sản và hướng dẫn quy trình kê khai nộp nghĩa vụ tài chính để sang tên Giấy chứng nhận.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Hình thức giao dịch",
      "detail": "Chuyển nhượng mua bán, tặng cho hay thừa kế; mối quan hệ huyết thống/hôn nhân giữa các bên (nếu có)."
    },
    {
      "field": "Giá trị giao dịch và bảng giá đất",
      "detail": "Giá ghi trên hợp đồng công chứng, diện tích đất, diện tích sàn nhà ở, cấp nhà và bảng giá đất do UBND cấp tỉnh ban hành."
    },
    {
      "field": "Tình trạng sở hữu nhà đất của bên bán",
      "detail": "Xác nhận bên bán có duy nhất 01 nhà ở/quyền sử dụng đất ở tại Việt Nam và thời gian sở hữu từ 183 ngày trở lên hay không."
    },
    {
      "field": "Thỏa thuận phân chia thuế phí",
      "detail": "Thỏa thuận trong hợp đồng về bên chịu thuế TNCN, lệ phí trước bạ, phí công chứng và phí thẩm định."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện miễn thuế TNCN và miễn lệ phí trước bạ",
      "actions": [
        "Xét diện miễn thuế theo khoản 1 và khoản 4 Điều 4 Luật Thuế TNCN: giao dịch giữa vợ-chồng, cha mẹ-con cái, ông bà-cháu, anh chị em ruột.",
        "Kiểm tra điều kiện miễn thuế trường hợp có duy nhất 01 nhà ở, quyền sử dụng đất ở (đứng tên tối thiểu 183 ngày, chuyển nhượng toàn bộ)."
      ]
    },
    {
      "stepTitle": "Xác định giá tính thuế và tính Thuế TNCN (2%)",
      "actions": [
        "So sánh giá chuyển nhượng ghi trên hợp đồng công chứng với giá đất/nhà theo Bảng giá của UBND cấp tỉnh; lấy mức giá cao hơn làm căn cứ tính thuế.",
        "Tính thuế TNCN bằng 2% x Giá tính thuế (hoặc 10% đối với phần giá trị vượt 10 triệu đồng nếu là nhận thừa kế, quà tặng không thuộc diện miễn)."
      ]
    },
    {
      "stepTitle": "Tính Lệ phí trước bạ (0,5%) và các loại phí hành chính",
      "actions": [
        "Tính Lệ phí trước bạ = 0,5% x Giá tính lệ phí trước bạ (tối đa 500 triệu đồng/tài sản theo Nghị định 10/2022/NĐ-CP).",
        "Tính Phí công chứng theo biểu lũy tiến giá trị tài sản tại Thông tư 257/2016/TT-BTC, cộng phí thẩm định hồ sơ và lệ phí cấp sổ mới."
      ]
    },
    {
      "stepTitle": "Chuẩn bị bộ hồ sơ kê khai thuế và đăng ký biến động",
      "actions": [
        "Chuẩn bị Tờ khai thuế TNCN (mẫu 03/BĐS-TNCN), Tờ khai lệ phí trước bạ (mẫu 01/LPTB), bản chính hợp đồng công chứng và bản sao GCN.",
        "Nộp hồ sơ tại Văn phòng đăng ký đất đai/Bộ phận một cửa trong thời hạn 10 ngày (khai thuế) và 30 ngày (đăng ký biến động) kể từ ngày công chứng."
      ]
    },
    {
      "stepTitle": "Nhận thông báo thuế, nộp tiền vào NSNN và nhận Giấy chứng nhận",
      "actions": [
        "Kiểm tra kỹ thông tin diện tích, vị trí thửa đất và số tiền trên Thông báo thuế trước khi nộp.",
        "Nộp tiền qua ngân hàng/kho bạc, nộp lại biên lai cho Văn phòng đăng ký đất đai để nhận GCN đã chỉnh lý hoặc cấp mới."
      ]
    }
  ],
  "rules": [
    "Thuế TNCN chuyển nhượng BĐS = 2% x Max(Giá hợp đồng công chứng, Giá theo Bảng giá đất UBND tỉnh).",
    "Lệ phí trước bạ = 0,5% x Giá tính LPTB (nếu giá hợp đồng cao hơn giá UBND tỉnh thì tính theo giá hợp đồng; nếu thấp hơn thì tính theo giá UBND tỉnh).",
    "Miễn thuế TNCN nhà ở duy nhất đòi hỏi 3 điều kiện đồng thời: Chỉ có quyền sở hữu/sử dụng duy nhất 1 nhà ở hoặc 1 thửa đất ở tại thời điểm chuyển nhượng + Thời gian sở hữu >= 183 ngày + Chuyển nhượng toàn bộ."
  ],
  "pitfalls": [
    "Hiểu nhầm tặng cho giữa anh chị em dâu/rể hoặc cô dì chú bác được miễn thuế TNCN và lệ phí trước bạ (thực tế chỉ miễn trong phạm vi quan hệ huyết thống/hôn nhân trực hệ quy định tại Luật).",
    "Kê khai thiếu thời gian sở hữu 183 ngày hoặc chuyển nhượng một phần thửa đất nhưng vẫn khai miễn thuế nhà ở duy nhất, dẫn đến bị cơ quan thuế bác hồ sơ miễn.",
    "Chậm nộp hồ sơ đăng ký biến động quá 30 ngày kể từ ngày công chứng dẫn đến bị xử phạt vi phạm hành chính về đất đai."
  ],
  "checklist": [
    "Bảng dự toán chi tiết Thuế TNCN, Lệ phí trước bạ, Phí công chứng và Phí sang tên.",
    "Bộ tờ khai thuế mẫu 03/BĐS-TNCN và 01/LPTB đã điền đầy đủ thông tin.",
    "Checklist hồ sơ chứng minh miễn thuế/miễn lệ phí (nếu thuộc diện miễn).",
    "Lộ trình 4 bước nộp hồ sơ, đóng thuế và nhận Giấy chứng nhận mới."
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
