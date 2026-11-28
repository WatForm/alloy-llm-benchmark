"""Report benchmark costs for pinned Hugging Face Inference Providers routes."""

from decimal import Decimal, InvalidOperation
from pathlib import Path

from usage_tracking import cost_report as render_cost_report


USAGE_DIR = "huggingface_usage"
PRICING_DATE = "2026-11-28"
# USD per million tokens: uncached input, cached input, output.
# Input and output rates: https://huggingface.co/inference/models
# Cache rates: Baseten pricing, DeepInfra Kimi pricing, Nebius via OpenRouter,
# and the Fireworks Qwen 3.8 Max serverless model page, respectively.
STANDARD_RATES = {
    "Qwen/Qwen3.8-27B:deepinfra": ("0.15", "0.038", "1.875"),
    "openai/gpt-oss-20b:deepinfra": ("0.03", "0.015", "0.14"),
    "google/gemma-3-4b-it:deepinfra": ("0.05", "0.05", "0.10"),
    "zai-org/GLM-5.3:baseten": ("1.40", "0.14", "4.40"),
    "moonshotai/Kimi-K3.1-Pro:deepinfra": ("1.90", "0.19", "9.50"),
    "deepseek-ai/DeepSeek-V4.1-Flash-1017:nebius": ("0.18", "0.0036", "0.72"),
    "Qwen/Qwen3.8-2.4T-A95B:fireworks": ("2.00", "0.25", "6.00"),
}


def reported_cost(record: dict) -> Decimal | None:
    usage = record.get("usage")
    if not isinstance(usage, dict):
        return None

    value = usage.get("cost")
    if value is None:
        return None
    try:
        amount = Decimal(str(value))
    except InvalidOperation:
        return None
    return amount if amount.is_finite() and amount >= 0 else None


def published_cost(record: dict) -> Decimal | None:
    rates = STANDARD_RATES.get(record.get("requested_model"))
    usage = record.get("usage")
    if rates is None or not isinstance(usage, dict):
        return None

    prompt = usage.get("prompt_tokens")
    output = usage.get("completion_tokens")
    prompt_details = usage.get("prompt_tokens_details") or {}
    if not isinstance(prompt_details, dict):
        return None
    cached = prompt_details.get("cached_tokens")
    if cached is None:
        cached = usage.get("prompt_cache_hit_tokens") or 0
    if any(type(count) is not int or count < 0 for count in (prompt, output, cached)):
        return None
    if cached > prompt:
        return None

    input_price, cached_price, output_price = map(Decimal, rates)
    # The reported completion count includes reasoning tokens.
    return (
        (prompt - cached) * input_price
        + cached * cached_price
        + output * output_price
    ) / 1_000_000


def cost_report(root: Path, manifest: dict, model: str) -> str:
    return render_cost_report(
        root,
        manifest,
        model,
        USAGE_DIR,
        f"Hugging Face API-reported costs and published-rate estimates (USD, {PRICING_DATE})\n"
        "Requests without a reported charge use token estimates when usage is available.",
        published_cost,
        reported_price_record=reported_cost,
    )
