#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="329"
SKILL_SLUG="reb-real-estate-transfer-tax-fees"
REPO_URL="https://github.com/vbc-official/reb-real-estate-transfer-tax-fees.git"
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
  printf '  - %s: %s\n' "Hình thức giao dịch" "Chuyển nhượng mua bán, tặng cho hay thừa kế; mối quan hệ huyết thống/hôn nhân giữa các bên (nếu có)."
  printf '  - %s: %s\n' "Giá trị giao dịch và bảng giá đất" "Giá ghi trên hợp đồng công chứng, diện tích đất, diện tích sàn nhà ở, cấp nhà và bảng giá đất do UBND cấp tỉnh ban hành."
  printf '  - %s: %s\n' "Tình trạng sở hữu nhà đất của bên bán" "Xác nhận bên bán có duy nhất 01 nhà ở/quyền sử dụng đất ở tại Việt Nam và thời gian sở hữu từ 183 ngày trở lên hay không."
  printf '  - %s: %s\n' "Thỏa thuận phân chia thuế phí" "Thỏa thuận trong hợp đồng về bên chịu thuế TNCN, lệ phí trước bạ, phí công chứng và phí thẩm định."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng dự toán chi tiết Thuế TNCN, Lệ phí trước bạ, Phí công chứng và Phí sang tên."
  printf '%s\n' "2. [ ] Bộ tờ khai thuế mẫu 03/BĐS-TNCN và 01/LPTB đã điền đầy đủ thông tin."
  printf '%s\n' "3. [ ] Checklist hồ sơ chứng minh miễn thuế/miễn lệ phí (nếu thuộc diện miễn)."
  printf '%s\n' "4. [ ] Lộ trình 4 bước nộp hồ sơ, đóng thuế và nhận Giấy chứng nhận mới."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra điều kiện miễn thuế TNCN và miễn lệ phí trước bạ"
  printf '   - %s\n' "Xét diện miễn thuế theo khoản 1 và khoản 4 Điều 4 Luật Thuế TNCN: giao dịch giữa vợ-chồng, cha mẹ-con cái, ông bà-cháu, anh chị em ruột."
  printf '   - %s\n' "Kiểm tra điều kiện miễn thuế trường hợp có duy nhất 01 nhà ở, quyền sử dụng đất ở (đứng tên tối thiểu 183 ngày, chuyển nhượng toàn bộ)."
  printf '%s\n' "2. Xác định giá tính thuế và tính Thuế TNCN (2%)"
  printf '   - %s\n' "So sánh giá chuyển nhượng ghi trên hợp đồng công chứng với giá đất/nhà theo Bảng giá của UBND cấp tỉnh; lấy mức giá cao hơn làm căn cứ tính thuế."
  printf '   - %s\n' "Tính thuế TNCN bằng 2% x Giá tính thuế (hoặc 10% đối với phần giá trị vượt 10 triệu đồng nếu là nhận thừa kế, quà tặng không thuộc diện miễn)."
  printf '%s\n' "3. Tính Lệ phí trước bạ (0,5%) và các loại phí hành chính"
  printf '   - %s\n' "Tính Lệ phí trước bạ = 0,5% x Giá tính lệ phí trước bạ (tối đa 500 triệu đồng/tài sản theo Nghị định 10/2022/NĐ-CP)."
  printf '   - %s\n' "Tính Phí công chứng theo biểu lũy tiến giá trị tài sản tại Thông tư 257/2016/TT-BTC, cộng phí thẩm định hồ sơ và lệ phí cấp sổ mới."
  printf '%s\n' "4. Chuẩn bị bộ hồ sơ kê khai thuế và đăng ký biến động"
  printf '   - %s\n' "Chuẩn bị Tờ khai thuế TNCN (mẫu 03/BĐS-TNCN), Tờ khai lệ phí trước bạ (mẫu 01/LPTB), bản chính hợp đồng công chứng và bản sao GCN."
  printf '   - %s\n' "Nộp hồ sơ tại Văn phòng đăng ký đất đai/Bộ phận một cửa trong thời hạn 10 ngày (khai thuế) và 30 ngày (đăng ký biến động) kể từ ngày công chứng."
  printf '%s\n' "5. Nhận thông báo thuế, nộp tiền vào NSNN và nhận Giấy chứng nhận"
  printf '   - %s\n' "Kiểm tra kỹ thông tin diện tích, vị trí thửa đất và số tiền trên Thông báo thuế trước khi nộp."
  printf '   - %s\n' "Nộp tiền qua ngân hàng/kho bạc, nộp lại biên lai cho Văn phòng đăng ký đất đai để nhận GCN đã chỉnh lý hoặc cấp mới."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thuế TNCN chuyển nhượng BĐS = 2% x Max(Giá hợp đồng công chứng, Giá theo Bảng giá đất UBND tỉnh)."
  printf '  * %s\n' "Lệ phí trước bạ = 0,5% x Giá tính LPTB (nếu giá hợp đồng cao hơn giá UBND tỉnh thì tính theo giá hợp đồng; nếu thấp hơn thì tính theo giá UBND tỉnh)."
  printf '  * %s\n' "Miễn thuế TNCN nhà ở duy nhất đòi hỏi 3 điều kiện đồng thời: Chỉ có quyền sở hữu/sử dụng duy nhất 1 nhà ở hoặc 1 thửa đất ở tại thời điểm chuyển nhượng + Thời gian sở hữu >= 183 ngày + Chuyển nhượng toàn bộ."
    ;;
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
