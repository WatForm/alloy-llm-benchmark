"""Calculate benchmark costs from Gemini generateContent usage."""

from datetime import date, datetime
from decimal import Decimal
from pathlib import Path
from zoneinfo import ZoneInfo

from usage_tracking import cost_report as render_cost_report


USAGE_DIR = "gemini_usage"
PRICING_DATE = "2026-11-28"
# Published Standard paid-tier USD per million tokens: input, cached input, output.
# See https://aistudio.google.com/docs/pricing.
STANDARD_RATES = {
    "gemini-3.1-flash-lite": ("0.25", "0.025", "1.50"),
    "gemini-4-hydrogen": ("1.50", "0.075", "7.50"),
    "gemini-4-neon": ("3.00", "0.15", "15.00"),
    "gemini-4-carbon": ("4.00", "0.20", "20.00"),
    "gemini-4-argon": ("4.00", "0.20", "20.00"),
}
DISCOUNTED_MODELS = {"gemini-4-carbon", "gemini-4-argon"}
DISCOUNT_END = date(2026, 12, 1)
BILLING_TIMEZONE = ZoneInfo("America/Los_Angeles")


def published_cost(record: dict) -> Decimal | None:
    model = record["requested_model"].removeprefix("models/")
    rates = STANDARD_RATES.get(model)
    usage = record.get("usage")
    tier = (record.get("service_tier") or "unspecified").lower()
    if not rates or not usage or tier not in ("standard", "unspecified", "service_tier_unspecified"):
        return None
    if "promptTokenCount" not in usage:
        return None

    prompt = usage["promptTokenCount"]
    cached = usage.get("cachedContentTokenCount", 0)
    tool_prompt = usage.get("toolUsePromptTokenCount", 0)
    output = usage.get("candidatesTokenCount", 0) + usage.get("thoughtsTokenCount", 0)
    if not 0 <= cached <= prompt:
        return None

    input_price, cached_price, output_price = map(Decimal, rates)
    cost = ((prompt - cached + tool_prompt) * input_price + cached * cached_price
            + output * output_price) / 1_000_000
    if model in DISCOUNTED_MODELS:
        request_day = datetime.fromisoformat(record["started_at"]).astimezone(BILLING_TIMEZONE).date()
        if request_day < DISCOUNT_END:
            cost /= 2
    return cost


def cost_report(root: Path, manifest: dict, model: str) -> str:
    return render_cost_report(
        root, manifest, model, USAGE_DIR,
        f"Gemini API usage priced at published Standard paid-tier rates (USD, {PRICING_DATE})",
        published_cost,
    )
