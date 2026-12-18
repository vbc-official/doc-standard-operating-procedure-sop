---
name: doc-standard-operating-procedure-sop
description: >-
  Use when: Documenting a repeatable operational, compliance, finance, or engineering workflow that multiple team members must execute identically. Creates unambiguous, auditable Standard Operating Procedures (SOPs) with clear scope, role ownership, preconditions, numbered imperative steps, verification gates, and rollback instructions. Produces: Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History. | Kích hoạt khi cần: Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán - Xây dựng quy trình vận hành chuẩn SOP minh bạch với phạm vi, vai trò sở hữu, điều kiện tiên quyết, các bước mệnh lệnh đánh số, cổng kiểm tra và hướng dẫn rollback..
---

# Writing Unambiguous, Auditable Standard Operating Procedures (SOPs) (Viết quy trình vận hành chuẩn (SOP) rõ ràng, dễ kiểm toán)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-standard-operating-procedure-sop`
> **VI Summary:** Xây dựng quy trình vận hành chuẩn SOP minh bạch với phạm vi, vai trò sở hữu, điều kiện tiên quyết, các bước mệnh lệnh đánh số, cổng kiểm tra và hướng dẫn rollback.

## 1. When to Use / Khi nào kích hoạt
- Documenting a repeatable operational, compliance, finance, or engineering workflow that multiple team members must execute identically.
- Preparing audit-ready SOPs for SOC 2, ISO 27001, HIPAA, or internal quality reviews.
- Eliminating tribal knowledge after an outage or handoff error caused by inconsistent execution.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Zero ambiguity: every step starts with an imperative verb, names an explicit role/owner, and specifies exact tool/system names.
- Built-in verification: an operator must know how to confirm each critical step succeeded before moving to the next.
- Safe failure handling: include explicit stop conditions, escalation paths, and rollback steps for destructive actions.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Process Name & Owner** | Official procedure title, owning role/team, review cadence, and effective date. |
| **Trigger & Scope** | What event initiates this SOP, what systems it covers, and what is explicitly out of scope. |
| **Roles & Permissions** | Required access levels, approvals, and RACI/owner mapping. |
| **Step Sequence & Edge Cases** | Exact sequence of actions, commands/UI paths, expected outputs, and failure recovery steps. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Imperative Voice Rule: Never write 'The engineer should check...' - write 'Verify that `status` equals `healthy`.'
- One Action Per Step: Split compound steps joined by 'and then' into separate numbered steps.
- No Orphan Pronouns: Repeat exact system or role names instead of writing 'it' or 'they'.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Assuming undocumented tribal knowledge ('connect to the usual bastion' without hostname or role).
- [!] Omitting rollback steps for database migrations, permission changes, or deployments.
- [!] Writing passive-voice descriptions of what usually happens instead of actionable instructions.

### Verification Checklist
- [ ] Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History.
- [ ] Every step uses imperative mood and names explicit tools/roles.
- [ ] Stop conditions and escalation contacts clearly defined.
- [ ] Dry-run walkthrough verified by someone other than the primary author.
