#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
