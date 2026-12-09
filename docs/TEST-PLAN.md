# Release acceptance

Status: pending execution; no test is claimed passed.

| ID | Scenario | Expected |
|---|---|---|
| F01 | Load demo twice | One course |
| F02 | Title 4/5/6/49/50/51 chars | Correct boundary behavior |
| F03 | 123 plus five spaces | Intentional defect detected |
| F04 | Invalid JSON or invalid answer index | Reject import |
| F05 | Answer incorrectly then correctly | Wrong-answer list clears |
| F06 | Export and restore | Records preserved |
| F07 | Malformed backup | Existing records preserved |
| F08 | HTML in lesson | Display as text |
| F09 | Reload | Local records retained |
| F10 | Generate remediation | Latest wrong questions included |
| S01 | Unauthenticated API request | Denied (backend pending) |
| S02 | Cross-user data access | Denied (backend pending) |
| S03 | Exceed quota | Denied (backend pending) |

Deployment and browser E2E verification pending.
