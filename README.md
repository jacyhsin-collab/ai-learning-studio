# AI Learning Studio V3.0 — Release candidate

[Live demo](https://jacyhsin-collab.github.io/ai-learning-studio/)

個人化 AI 互動學習平台。免費模式：產生指令、外部 AI、JSON 匯入、情境實驗、測驗、錯題補強、備份還原。雲端模式：既有帳號登入、主動備份。API 模式：管理員授權、每日五次、伺服器端金鑰。

## Setup
GitHub Pages main root. Supabase shared project: learning_workspace, learning_api_access, learning_api_usage. SQL under supabase/. Edge Function learning-generate deployed with JWT verification. Set LEARNING_OPENAI_API_KEY in Edge Function secrets, never in GitHub. Grant API access to an explicitly authorized user. Quota resets UTC midnight; failed upstream calls count. No public signup. Sessions are memory-only.

## Release status
Source and backend deployment confirmed. Provider secret, account authorization, live browser E2E tests and cross-account tests pending. See docs/TEST-PLAN.md. Not yet a verified production release.
