# alloy-llm-benchmark

Scripts for running an Alloy benchmark workflow:
1. generate Alloy models from English descriptions,
2. score generated models against reference models and known instances.

## 1) Setup

### Python environment

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install openai
```

The `openai` package is only needed when running with the OpenAI provider.
Anthropic and Gemini calls use their HTTPS APIs directly.

### API key setup

For benchmark runs, put the API key in the file for the provider used by the
selected model:

```text
./secret/openai_key     # OpenAI
./secret/anthropic_key  # Claude through Anthropic
./secret/gemini_key     # Gemini
```

Create only the file for the provider you are using and paste only the raw key
value into it. For example, for Claude:

```text
./secret/anthropic_key
```

This provider configuration is for running this benchmark generation workflow; it
does not change the separate benchmark-creation repository.

## 2) Java requirements (for generation and scoring)

Generation and scoring use Java tools:
1. `scoring/alloy-diff.jar` (Java 17)
2. `scoring/org.alloytools.alloy.dist-6.2.0.jar` (Java 17)
3. `scoring/CompoSAT.jar` (Java 8)

Generation syntax checks and scoring require explicit Java homes:
1. `JAVA_HOME_17`
2. `JAVA_HOME_8`

Set these in your shell before running scoring:

```bash
export JAVA_HOME_17="/path/to/jdk-17"
export JAVA_HOME_8="/path/to/jdk-8"
```

Verify both:

```bash
echo "$JAVA_HOME_17"
"$JAVA_HOME_17/bin/java" -version
"$JAVA_HOME_17/bin/javac" -version

echo "$JAVA_HOME_8"
"$JAVA_HOME_8/bin/java" -version
```

Expected major versions:
1. `JAVA_HOME_17/bin/java` reports 17
2. `JAVA_HOME_8/bin/java` reports 1.8 (or 8)

## 3) Benchmark layout

The default run in this repository uses:

```text
benchmark/descriptions/   # input English descriptions (.md)
benchmark/outputs/        # generated Alloy outputs (.als)
benchmark/models/         # reference Alloy models (.als)
benchmark/instances/      # XML instances grouped by model/scope
benchmark/generalInstances/ # exact-scope XML instances grouped by model/scope
```

Prompt scaffolding is read from:

```text
prompts/english-alloy-prefix.txt
prompts/english-alloy-suffix.txt
```

## 4) Generate Alloy outputs from descriptions

Run:

```bash
python3 scripts/main.py benchmark/descriptions benchmark/outputs --model gpt-5-6-xhigh
```

To use Claude through Anthropic or Gemini:

```bash
python3 scripts/main.py benchmark/descriptions benchmark/outputs --model claude-sonnet-4
python3 scripts/main.py benchmark/descriptions benchmark/outputs --model gemini-2-5-pro
```

What this does:
1. reads each `.md` description file,
2. wraps it with the prompt prefix and suffix,
3. calls the LLM in parallel,
4. checks the generated `.als` syntax,
5. if syntax is invalid, retries up to 2 times (3 attempts total) using a repair prompt that includes prior attempts and syntax errors,
6. writes all attempts as `<model>.attempt1.als`, `<model>.attempt2.als`, `<model>.attempt3.als` (as needed),
7. writes/overwrites `<model>.als` with the final attempt for compatibility.

## 5) Score outputs against models and instances

Run:

```bash
python3 scripts/score.py benchmark/outputs benchmark/models benchmark/instances benchmark/generalInstances
```

Optional explicit report path:

```bash
python3 scripts/score.py benchmark/outputs benchmark/models benchmark/instances benchmark/generalInstances benchmark/outputs/scores.txt
```

What this does for each model:
1. selects the final attempt file for each model (`<model>.attemptN.als` if present, otherwise `<model>.als`),
2. computes syntax-attempt score (`/3`): `3/3` if attempt 1 is syntactically valid, `2/3` if attempt 2, `1/3` if attempt 3, `0/3` if none,
3. runs Ringert/SemDiff implications in both directions for scopes `1..max(composat_max_scope, general_max_scope)`,
4. checks CompoSAT instances from the original model against the output model (`original => output`),
5. checks general instances from the original model against the output model (`original => output`),
6. runs CompoSAT on the output model for scopes `1..composat_max_scope`, then checks those instances against the original model (`output => original`),
7. runs `InstanceGenerator` on the output model for scopes `1..general_max_scope`, then checks those instances against the original model (`output => original`).

If the final output fails the Alloy 6 syntax check, the scorer skips all
semantic checks and assigns the task zero points.

Notes:
1. Generated-side CompoSAT runs in scoring have a `120s` internal search budget per scope (`--time-limit 120`) and a `900s` external timeout. The internal budget lets CompoSAT finish and write an ensemble from candidates found so far; it is checked between operations, so the external limit remains a safety net. A hard timeout still scores as a generation failure.
2. `InstanceGenerator` runs in scoring also has a `900s` timeout per scope.
3. Regenerated output-side XML instances are deduplicated across scopes for each model before scoring. Duplicate detection compares XML instance content after stripping run metadata such as `command`, `filename`, and `maxseq`.
4. For regenerated general instances, scoring asks for the same per-scope count as the reference corpus. It starts with `2*x` candidates, then retries with `3*x`, `4*x`, and so on until it either keeps `x` unique new instances, reaches the `10*x` candidate limit, or `InstanceGenerator` exhausts the scope.
5. If a timeout occurs, `scores.txt` includes a clear `TIMEOUT` line listing the timed-out scope(s).
6. Multiple models can be scored in parallel. Control it with `SCORE_MODEL_WORKERS` (default: up to `4`, capped by model count).
7. CompoSAT scopes and general-instance scopes for a single model are each processed sequentially.

Example:

```bash
SCORE_MODEL_WORKERS=3 python3 scripts/score.py benchmark/outputs benchmark/models benchmark/instances benchmark/generalInstances
```

The scoring report is written to:

```text
benchmark/outputs/scores.txt
```

To compute the separate weighted final score from an existing report:

```bash
python3 scripts/final_score.py benchmark/outputs/scores.txt benchmark/outputs/final_score.txt
```

The output file contains only the final score out of 100, rounded to one decimal
place. The original `scores.txt` report is not modified.

## 6) Model configuration

Generation takes one configured model alias:

```bash
python3 scripts/main.py benchmark/descriptions benchmark/outputs --model gpt-5-6-xhigh
```

Aliases are defined in `MODEL_CONFIGS` at the top of:

```text
scripts/llm.py
```

Each alias maps to its provider, API model name, and provider-specific options.
For example:

```python
"gpt-5-6-xhigh": {
	"provider": "openai",
	"api_model": "gpt-5.6-sol",
	"reasoning_effort": "xhigh",
}
```

To add a model, add another entry to `MODEL_CONFIGS`. The command line then uses
only that alias; the provider and request settings are selected automatically.

## 7) Complete three-run final campaign

The final campaign orchestrator runs every alias currently configured in
`scripts/llm.py` three times. For each run it generates the Alloy models, runs
the full scorer, computes the weighted score out of 100, and updates campaign
summaries:

```bash
venv/bin/python scripts/final_run.py
```

The default layout is:

```text
final-run/
  .campaign/
    .campaign.lock
    manifest.json
    progress.json
    orchestrator.log
    summary.txt
    summary.csv
    summary.json
  <model-alias>/
    summary.txt
    run-1/
      *.als
      generation.log
      scoring.log
      scores.txt
      final-score.log
      final_score.txt
    run-2/
    run-3/
```

Jobs run sequentially in round-robin order (`run-1` for every model, then
`run-2`, then `run-3`) so concurrent Alloy processes cannot create artificial
timeouts. Quiet subprocesses emit periodic heartbeats. A failed phase is
retried, incomplete generation retries only missing descriptions, and rerunning
the same command safely resumes completed work.

Useful checks and recovery commands:

```bash
# Show the complete campaign plan without writing files or calling an API.
venv/bin/python scripts/final_run.py --dry-run

# Verify API keys, Python dependencies, Java installations, and benchmark data.
venv/bin/python scripts/final_run.py --preflight-only

# Rebuild summaries from reports already on disk.
venv/bin/python scripts/final_run.py --summarize-only

# Resume only selected jobs after investigating a failure.
venv/bin/python scripts/final_run.py \
  --models claude-opus-5 gemini-pro \
  --run-numbers 2 3
```

An existing campaign records a digest of the benchmark inputs and model
configuration. Resume stops if those inputs changed, preventing results from
different benchmark versions from being mixed accidentally.

For an unattended run, start `scripts/final_run_supervisor.sh` through the
operating system's service manager (for example, `launchctl` on macOS). The
supervisor repeatedly resumes an incomplete campaign after process-level
failures and exits only after `final-run/.campaign/COMPLETE` exists. For a long macOS run,
also keep an idle-sleep assertion active (for example with `caffeinate`) until
the campaign completes.

## 8) GPT-6 Luna generation, scoring, and cost

Generate all three repetitions using the OpenAI key in `secret/openai_key`.
The runner uses Java 17 for the existing syntax repair loop.

```bash
export JAVA_HOME_17="$(/usr/libexec/java_home -v 17)"
venv/bin/python scripts/final_run.py --generate-only --models gpt-6-luna-medium
```

Score the saved outputs later. Scoring uses Java 8 for CompoSAT and requires
no API credentials.

```bash
export JAVA_HOME_17="$(/usr/libexec/java_home -v 17)"
export JAVA_HOME_8="$(/usr/libexec/java_home -v 1.8)"
venv/bin/python scripts/final_run.py --score-only
```

Each `final-run/gpt-6-luna-medium/run-N/` contains the Alloy outputs and attempt files,
the OpenAI request records in `openai_usage/`, and the scores after local
scoring. Generation writes a line per run to the model-level `costs.txt`.
Rebuild that file from the saved usage at any time after the runner exits.

```bash
venv/bin/python scripts/final_costs.py
```

Cost is calculated from each response's token counts at the published OpenAI
Standard rates dated in the report. This includes cached reads, cache writes,
and output tokens including reasoning. Across providers, the cost reports
count the saved attempts used in scoring, including syntax repairs. The
request logs also retain rejected, interrupted, and superseded requests for
billing reconciliation. A subtotal indicates that the run has missing outputs
or a saved attempt lacks priced usage.
The figures are benchmark costs at public rates. Organization billing records
can be used to reconcile aggregate charges separately.

All three commands default to `final-run`. The directory has one folder per
model alias and a hidden `.campaign` folder for the manifest, progress,
logs, and campaign summaries. Use the same `--root` on all three commands
for a different campaign directory.

To add a model or reasoning level to a campaign, define its own alias in
`scripts/llm.py` and pass it to `--generate-only --models`. The new alias gets
its own run directories under the same root.

## 9) Claude and Luna generation at medium effort

The Claude presets use adaptive thinking at `medium` with a 16,384-token
output cap and the shared key in `secret/anthropic_key`. The Luna preset
uses `medium` effort with the same OpenAI request settings as the other
GPT medium presets and the key in `secret/openai_key`.

```bash
export JAVA_HOME_17="$(/usr/libexec/java_home -v 17)"
venv/bin/python scripts/final_run.py --generate-only --models \
  claude-fable-5-2-medium claude-opus-5-5-medium \
  claude-sonnet-5-5-medium claude-haiku-5-5-medium \
  gpt-6-luna-medium
```

Generation records request usage in `anthropic_usage/` or `openai_usage/`
inside each run and writes `costs.txt` under each model alias. The figures
use the provider's published Standard rates, including cached input and
thinking.
Rebuild them with `venv/bin/python scripts/final_costs.py`. Use the same local
scoring command as in section 8 after generation finishes.

## 10) Gemini 4 generation and cost

These presets use Gemini 4 at `medium` thinking with a 16,384-token output
limit. They share the Gemini API key in `secret/gemini_key`. Check that the
project tied to the key has paid-tier billing and generation quota.

```bash
export JAVA_HOME_17="$(/usr/libexec/java_home -v 17)"
venv/bin/python scripts/final_run.py --generate-only --models \
  gemini-4-hydrogen-medium gemini-4-neon-medium \
  gemini-4-carbon-medium gemini-4-argon-medium
```

Usage is saved in each run's `gemini_usage/` directory. Each model's
`costs.txt` sums input, cached input, and output including thinking at
published Standard paid-tier rates. Carbon and Argon use their published
introductory rates through November 30, 2026, using the Pacific billing
day for the price change. Rebuild the reports with
`venv/bin/python scripts/final_costs.py`.
