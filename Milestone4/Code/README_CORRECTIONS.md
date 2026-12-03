# FreightQuote AI — consolidated corrected project

This package contains the corrected project files and the matching static UI assets.

## Corrections included
- Conservative taught-answer matching to avoid one-word/compound-topic false positives.
- Copilot Insights combines legacy unanswered records and route logs without simple double-counting.
- Simplify/rephrase requests now report that rewriting is unavailable when AI_MODE is off or the model is unavailable; they no longer return an unchanged answer under a rewritten label.
- Frontend sends the prior answer for both simplify and rephrase requests.
- Teach Copilot target and wording updated to 200 questions.
- Routine privacy purge retains audit_log rows.
- Document download endpoint returns existing files correctly and returns 404 only when missing.
- Static assets are placed under static/ with the filenames referenced by index.html, including vendor libraries and Inter fonts.
- UI uses a navy/teal freight operations theme with clear amber and red status colours.

## Build once after replacing the project
From this directory:
```bash
docker compose down
docker compose build --no-cache
docker compose up -d
```
Do **not** add `-v` to `docker compose down`; that would remove persistent database/model-cache volumes.

Default configuration remains `AI_MODE=off`, `APP_KIND=Freight`, `APP_DATA_DIR=/data`. The package has not been validated by running Docker in this environment. Python syntax and source-level checks are performed separately; test the container and UI after the single rebuild.
