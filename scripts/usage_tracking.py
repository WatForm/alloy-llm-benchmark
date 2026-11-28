"""Persist per-request token usage and summarize it by benchmark run."""

from collections.abc import Callable
from datetime import datetime, timezone
from decimal import Decimal
import json
import os
from pathlib import Path
from uuid import uuid4


class UsageLogError(RuntimeError):
    """The usage record could not be saved."""


def save_request(path: Path, record: dict) -> None:
    temporary = path.with_suffix(".tmp")
    try:
        temporary.write_text(json.dumps(record) + "\n", encoding="utf-8")
        os.replace(temporary, path)
    except OSError as error:
        raise UsageLogError(f"Could not record API usage in {path.parent}: {error}") from error


def record_start(usage_dir: Path, config: dict, output_file: Path) -> tuple[Path, dict]:
    record = {
        "started_at": datetime.now(timezone.utc).isoformat(),
        "requested_model": config["api_model"],
        "reasoning_effort": config.get("reasoning_effort") or config.get("effort") or config.get("thinking_level"),
        "output_file": output_file.name,
        "status": "started",
    }
    if "max_tokens" in config:
        record["max_tokens"] = config["max_tokens"]
    usage_dir.mkdir(parents=True, exist_ok=True)
    path = usage_dir / f"{uuid4().hex}.json"
    save_request(path, record)
    return path, record


def cost_report(
    root: Path,
    manifest: dict,
    model: str,
    usage_dir: str,
    pricing_label: str,
    price_record: Callable[[dict], Decimal | None],
    *,
    reported_price_record: Callable[[dict], Decimal | None] | None = None,
) -> str:
    lines = [
        pricing_label,
        "Unpriced requests lack reported usage or supported pricing.",
        "",
    ]
    for number in range(1, manifest["runs_per_model"] + 1):
        run_dir = root / model / f"run-{number}"
        tasks = manifest["description_names"]
        saved_tasks = {task for task in tasks if (run_dir / f"{task}.als").is_file()}
        metered_tasks = set()
        total = Decimal(0)
        priced = 0
        unpriced = 0
        reported_requests = 0
        reported_total = Decimal(0)
        for path in sorted((run_dir / usage_dir).glob("*.json")):
            record = json.loads(path.read_text(encoding="utf-8"))
            amount = reported_price_record(record) if reported_price_record is not None else None
            if amount is not None:
                reported_requests += 1
                reported_total += amount
            else:
                amount = price_record(record)
            if amount is None:
                unpriced += 1
                continue
            priced += 1
            total += amount
            metered_tasks.add(Path(record["output_file"]).stem.rsplit(".attempt", 1)[0])

        details = [f"priced requests = {priced}"]
        if reported_price_record is not None and priced:
            details.append(f"API-reported = ${reported_total.normalize():f} across {reported_requests} requests")
            estimated_requests = priced - reported_requests
            if estimated_requests:
                estimated_total = total - reported_total
                details.append(f"estimated = ${estimated_total.normalize():f} across {estimated_requests} requests")
        if unpriced:
            details.append(f"unpriced requests = {unpriced}")
        missing_usage = saved_tasks - metered_tasks
        if missing_usage:
            details.append(f"{len(missing_usage)} saved tasks without priced usage")
        incomplete = len(saved_tasks) != len(tasks)
        if incomplete:
            details.append(f"{len(saved_tasks)}/{len(tasks)} outputs saved")
        amount = "no priced usage yet"
        if priced:
            amount = f"${total.normalize():f}"
            if incomplete or missing_usage or unpriced:
                amount += " priced subtotal"
        lines.append(f"Run {number}: {amount} ({', '.join(details)})")

    return "\n".join(lines) + "\n"
