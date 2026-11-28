"""Calculate benchmark costs from Anthropic Messages API usage."""

from decimal import Decimal
from pathlib import Path

from usage_tracking import cost_report as render_cost_report


USAGE_DIR = "anthropic_usage"
PRICING_DATE = "2026-11-28"
# Published Standard USD per million tokens: input, cache reads, output.
# See https://platform.claude.com/docs/en/about-claude/pricing.
STANDARD_RATES = {
    "claude-fable-5-2": ("8.00", "0.20", "40.00"),
    "claude-opus-5-5": ("4.00", "0.20", "20.00"),
    "claude-sonnet-5-5": ("2.00", "0.10", "10.00"),
    "claude-haiku-5-5": ("0.10", "0.01", "0.50"),
    "claude-opus-5": ("5.00", "0.50", "25.00"),
    "claude-sonnet-5": ("2.00", "0.20", "10.00"),
    "claude-haiku-4-5-20251001": ("1.00", "0.10", "5.00"),
}


def published_cost(record: dict) -> Decimal | None:
    model = record["requested_model"]
    rates = STANDARD_RATES.get(model)
    usage = record.get("usage")
    if not rates or not usage:
        return None
    if usage.get("service_tier") not in (None, "standard") or usage.get("speed") not in (None, "standard"):
        return None

    # Anthropic reports uncached input separately from both cache categories.
    input_tokens = usage["input_tokens"]
    output_tokens = usage["output_tokens"]
    cached = usage.get("cache_read_input_tokens") or 0
    writes = usage.get("cache_creation_input_tokens") or 0
    long_writes = (usage.get("cache_creation") or {}).get("ephemeral_1h_input_tokens") or 0
    if not 0 <= long_writes <= writes:
        return None

    input_price, cached_price, output_price = map(Decimal, rates)
    total = (
        input_tokens * input_price
        + cached * cached_price
        + (writes - long_writes) * input_price * Decimal("1.25")
        + long_writes * input_price * 2
        # output_tokens already includes thinking.
        + output_tokens * output_price
    ) / 1_000_000

    if model == "claude-haiku-5-5" and input_tokens + cached + writes > 100_000:
        total *= 5
    if usage.get("inference_geo") == "us":
        total *= Decimal("1.10")
    return total


def cost_report(root: Path, manifest: dict, model: str) -> str:
    return render_cost_report(
        root, manifest, model, USAGE_DIR,
        f"Anthropic API usage priced at published Standard rates (USD, {PRICING_DATE})",
        published_cost,
    )
