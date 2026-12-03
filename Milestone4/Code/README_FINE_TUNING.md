# FreightQuote AI — Copilot fine-tuning package

## What this tuning changes

This is **retrieval/knowledge tuning**, not neural-network weight fine-tuning. It does not train or download Qwen, NLLB, embeddings, or rerankers. It works in `AI_MODE=off` by loading curated taught answers into the existing Copilot teaching store and adding the provided freight-domain reference to the existing BM25/RAG knowledge index.

Included inputs:
- `freightquote_copilot_teaching_270.csv`: 220 domain questions plus 50 application-specific questions (270 unique questions).
- `FreightQuote_AI_Knowledge_Base.txt`: the supplied freight-domain knowledge base.
- `fine_tune_copilot.py`: repeatable, idempotent importer and exact-question verification.
- `fine_tune_tests.py`: retrieval regression checks.

The 220-question section meets the supplied topic minimums: Incoterms 25; Customs/HS codes 25; Shipping documents 20; Container/cargo 20; Freight rates/surcharges 25; Demurrage/detention 15; Ports/congestion 20; Weather/route risk 20; Marine insurance 15; Trade finance 15; Application/KPI definitions 20.

## Apply it to the running Docker app

Run these commands from the project folder:

```bash
docker compose up -d --build
docker compose exec freightquote python fine_tune_copilot.py
docker compose exec freightquote python fine_tune_tests.py
```

The importer writes to the app's persistent `/data` database volume. It can be run again safely: identical questions update in place, and the knowledge-base document is replaced rather than duplicated. Do not run `docker compose down -v`; that removes persistent app data.

## Local run (without Docker)

```bash
# Windows PowerShell
$env:APP_KIND="Freight"
$env:APP_DATA_DIR=".\\runtime_data"
python fine_tune_copilot.py
python fine_tune_tests.py
```

## Important data boundary

The knowledge base explicitly does not contain live freight rates, carrier schedules, shipment records, customer data, or current port conditions. Those values must come from the application's live database/feed or another verified current source. The Copilot should not invent them from these static teaching answers. Local customs, insurance, legal, tax and contract requirements vary; verify operational decisions with the relevant authority/provider.

## Test scope

The importer verifies all 270 canonical questions resolve to their exact taught answer and checks that the knowledge base is inserted into RAG. The regression test covers representative paraphrases, the demurrage/detention distinction, and refusal to invent a current freight rate. These are source-level/application logic checks; they do not prove full Docker, browser UI, all AI modes, or end-to-end performance. This laptop configuration should remain `AI_MODE=off` unless the milestone's hardware requirements for another mode are met.
