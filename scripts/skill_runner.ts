import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "406",
  "slug": "doc-standard-operating-procedure-sop",
  "title": "Writing Unambiguous, Auditable Standard Operating Procedures (SOPs)",
  "description": "Creates unambiguous, auditable Standard Operating Procedures (SOPs) with clear scope, role ownership, preconditions, numbered imperative steps, verification gates, and rollback instructions.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Process Name & Owner",
      "detail": "Official procedure title, owning role/team, review cadence, and effective date."
    },
    {
      "field": "Trigger & Scope",
      "detail": "What event initiates this SOP, what systems it covers, and what is explicitly out of scope."
    },
    {
      "field": "Roles & Permissions",
      "detail": "Required access levels, approvals, and RACI/owner mapping."
    },
    {
      "field": "Step Sequence & Edge Cases",
      "detail": "Exact sequence of actions, commands/UI paths, expected outputs, and failure recovery steps."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Author the SOP Control Header",
      "actions": [
        "Create a metadata block containing Document ID, Version, Owner Role, Approver, Effective Date, and Review Cycle.",
        "Write a 2-sentence Purpose statement and explicit In-Scope / Out-of-Scope boundaries."
      ]
    },
    {
      "stepTitle": "Specify Prerequisites and Safety Warnings",
      "actions": [
        "List required credentials, VPN/environment access, tools, and pre-flight checks before Step 1.",
        "Add prominent Warning/Caution callouts for any irreversible or production-impacting actions."
      ]
    },
    {
      "stepTitle": "Write Numbered Imperative Steps with Verification",
      "actions": [
        "Break the workflow into numbered steps (1, 2, 3...) where each step contains one atomic action starting with a verb ('Run', 'Verify', 'Click', 'Approve').",
        "Attach an 'Expected Result' or 'Pass Criteria' line to every critical step so errors are caught immediately."
      ]
    },
    {
      "stepTitle": "Document Escalation and Rollback Procedures",
      "actions": [
        "Define exact stop conditions (when to abort) and who to page or notify with SLA expectations.",
        "Provide step-by-step rollback instructions to restore the prior known-good state."
      ]
    },
    {
      "stepTitle": "Add Audit Trail and Revision History",
      "actions": [
        "Specify what logs, screenshots, or ticket approvals must be archived as proof of execution.",
        "Include a Revision History table recording version, date, author, and summary of changes."
      ]
    }
  ],
  "rules": [
    "Imperative Voice Rule: Never write 'The engineer should check...' - write 'Verify that `status` equals `healthy`.'",
    "One Action Per Step: Split compound steps joined by 'and then' into separate numbered steps.",
    "No Orphan Pronouns: Repeat exact system or role names instead of writing 'it' or 'they'."
  ],
  "pitfalls": [
    "Assuming undocumented tribal knowledge ('connect to the usual bastion' without hostname or role).",
    "Omitting rollback steps for database migrations, permission changes, or deployments.",
    "Writing passive-voice descriptions of what usually happens instead of actionable instructions."
  ],
  "checklist": [
    "Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History.",
    "Every step uses imperative mood and names explicit tools/roles.",
    "Stop conditions and escalation contacts clearly defined.",
    "Dry-run walkthrough verified by someone other than the primary author."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
