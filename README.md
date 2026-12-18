# Writing Unambiguous, Auditable Standard Operating Procedures (SOPs) (Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-standard-operating-procedure-sop` | **License:** MIT

- **EN:** Creates unambiguous, auditable Standard Operating Procedures (SOPs) with clear scope, role ownership, preconditions, numbered imperative steps, verification gates, and rollback instructions.
- **VI:** **Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán** - Xây dựng quy trình vận hành chuẩn SOP minh bạch với phạm vi, vai trò sở hữu, điều kiện tiên quyết, các bước mệnh lệnh đánh số, cổng kiểm tra và hướng dẫn rollback.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing Unambiguous, Auditable Standard Operating Procedures (SOPs)** (**Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Documenting a repeatable operational, compliance, finance, or engineering workflow that multiple team members must execute identically.
- Preparing audit-ready SOPs for SOC 2, ISO 27001, HIPAA, or internal quality reviews.
- Eliminating tribal knowledge after an outage or handoff error caused by inconsistent execution.

**Sample Prompts (EN / VI):**
- *"Use `doc-standard-operating-procedure-sop` to execute Writing Unambiguous, Auditable Standard Operating Procedures (SOPs) for my current project."*
- *"Áp dụng skill `doc-standard-operating-procedure-sop` (Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing Unambiguous, Auditable Standard Operating Procedures (SOPs)."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Zero ambiguity: every step starts with an imperative verb, names an explicit role/owner, and specifies exact tool/system names.
- Built-in verification: an operator must know how to confirm each critical step succeeded before moving to the next.
- Safe failure handling: include explicit stop conditions, escalation paths, and rollback steps for destructive actions.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Process Name & Owner** | Official procedure title, owning role/team, review cadence, and effective date. |
| **Trigger & Scope** | What event initiates this SOP, what systems it covers, and what is explicitly out of scope. |
| **Roles & Permissions** | Required access levels, approvals, and RACI/owner mapping. |
| **Step Sequence & Edge Cases** | Exact sequence of actions, commands/UI paths, expected outputs, and failure recovery steps. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Process Name & Owner": "<Official procedure title, owning role/team, revi>",
  "Trigger & Scope": "<What event initiates this SOP, what systems it c>",
  "Roles & Permissions": "<Required access levels, approvals, and RACI/owne>",
  "Step Sequence & Edge Cases": "<Exact sequence of actions, commands/UI paths, ex>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Author the SOP Control Header
  - Create a metadata block containing Document ID, Version, Owner Role, Approver, Effective Date, and Review Cycle.
  - Write a 2-sentence Purpose statement and explicit In-Scope / Out-of-Scope boundaries.

### Step 2: Specify Prerequisites and Safety Warnings
  - List required credentials, VPN/environment access, tools, and pre-flight checks before Step 1.
  - Add prominent Warning/Caution callouts for any irreversible or production-impacting actions.

### Step 3: Write Numbered Imperative Steps with Verification
  - Break the workflow into numbered steps (1, 2, 3...) where each step contains one atomic action starting with a verb ('Run', 'Verify', 'Click', 'Approve').
  - Attach an 'Expected Result' or 'Pass Criteria' line to every critical step so errors are caught immediately.

### Step 4: Document Escalation and Rollback Procedures
  - Define exact stop conditions (when to abort) and who to page or notify with SLA expectations.
  - Provide step-by-step rollback instructions to restore the prior known-good state.

### Step 5: Add Audit Trail and Revision History
  - Specify what logs, screenshots, or ticket approvals must be archived as proof of execution.
  - Include a Revision History table recording version, date, author, and summary of changes.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Imperative Voice Rule: Never write 'The engineer should check...' - write 'Verify that `status` equals `healthy`.'
- One Action Per Step: Split compound steps joined by 'and then' into separate numbered steps.
- No Orphan Pronouns: Repeat exact system or role names instead of writing 'it' or 'they'.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Assuming undocumented tribal knowledge ('connect to the usual bastion' without hostname or role).
- [!] Omitting rollback steps for database migrations, permission changes, or deployments.
- [!] Writing passive-voice descriptions of what usually happens instead of actionable instructions.

### Verification Checklist
- [ ] Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History.
- [ ] Every step uses imperative mood and names explicit tools/roles.
- [ ] Stop conditions and escalation contacts clearly defined.
- [ ] Dry-run walkthrough verified by someone other than the primary author.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-standard-operating-procedure-sop.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-standard-operating-procedure-sop` (Windows) or `~/.gemini/config/plugins/doc-standard-operating-procedure-sop` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-standard-operating-procedure-sop/` into `.agents/skills/doc-standard-operating-procedure-sop` or `.claude/skills/doc-standard-operating-procedure-sop`.

### Repository Layout / Cấu trúc tệp
```text
doc-standard-operating-procedure-sop/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-standard-operating-procedure-sop/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
