"""Calculate benchmark costs from OpenAI Responses API usage."""

from decimal import Decimal
from pathlib import Path

from usage_tracking import cost_report as render_cost_report


USAGE_DIR = "openai_usage"
PRICING_DATE = "2026-11-27"
# Published Standard USD per million tokens, in order: input, cached input, output.
# See https://developers.openai.com/api/docs/pricing and the individual model pages.
STANDARD_RATES = {
    "gpt-4o-mini-2024-07-18": ("0.15", "0.075", "0.60"),
    "gpt-6.2-astra": ("8.00", "0.40", "40.00"),
    "gpt-6.2-sol": ("2.00", "0.10", "10.00"),
    "gpt-6.1-terra": ("1.00", "0.05", "5.00"),
    "gpt-6-luna": ("0.10", "0.01", "0.50"),
    "gpt-5.6-sol": ("4.00", "0.40", "20.00"),
    "gpt-5.6-terra": ("2.00", "0.20", "12.00"),
    "gpt-5.6-luna": ("0.20", "0.02", "1.20"),
}


def published_cost(record: dict) -> Decimal | None:
    rates = STANDARD_RATES.get(record["requested_model"])
    usage = record.get("usage")
    if not rates or not usage or record.get("service_tier") not in (None, "default"):
        return None

    input_price, cached_price, output_price = map(Decimal, rates)
    input_tokens = usage["input_tokens"]
    output_tokens = usage["output_tokens"]
    details = usage.get("input_tokens_details") or {}
    cached = details.get("cached_tokens") or 0
    cache_writes = details.get("cache_write_tokens") or 0
    lifetime = details.get("cache_write_tokens_details") or {}
    long_writes = lifetime.get("ttl_12h_tokens") or 0
    uncached = input_tokens - cached - cache_writes
    if uncached < 0 or not 0 <= long_writes <= cache_writes:
        return None

    if input_tokens > 272_000:
        input_price *= 2
        cached_price *= 2
        output_price *= Decimal("1.5")

    short_write_price = input_price * Decimal("1.25")
    long_write_price = input_price * Decimal("2.5")
    return (
        uncached * input_price
        + cached * cached_price
        + (cache_writes - long_writes) * short_write_price
        + long_writes * long_write_price
        # Responses API output_tokens already includes reasoning tokens.
        + output_tokens * output_price
    ) / 1_000_000



def cost_report(root: Path, manifest: dict, model: str) -> str:
    return render_cost_report(
        root, manifest, model, USAGE_DIR,
        f"OpenAI API usage priced at published Standard rates (USD, {PRICING_DATE})",
        published_cost,
    )
