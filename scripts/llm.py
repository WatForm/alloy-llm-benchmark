#!/usr/bin/env python3
"""Call one configured LLM for a prompt file."""

from __future__ import annotations

import argparse
import importlib
import json
import os
from pathlib import Path
import random
import re
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.parse import quote
from urllib.request import Request, urlopen

from usage_tracking import UsageLogError, record_start, save_request


# Add benchmark model aliases here. The command line accepts only these aliases.
MODEL_CONFIGS = {
    "gpt-4o-mini": {
        "provider": "openai",
        "api_model": "gpt-4o-mini-2024-07-18",
    },
    "gpt-6-luna-low": {
        "provider": "openai",
        "api_model": "gpt-6-luna",
        "reasoning_effort": "low",
    },
    "gpt-6.2-astra-medium": {
        "provider": "openai",
        "api_model": "gpt-6.2-astra",
        "reasoning_effort": "medium",
    },
    "gpt-6.2-sol-medium": {
        "provider": "openai",
        "api_model": "gpt-6.2-sol",
        "reasoning_effort": "medium",
    },
    "gpt-6.1-terra-medium": {
        "provider": "openai",
        "api_model": "gpt-6.1-terra",
        "reasoning_effort": "medium",
    },
    "gpt-6-luna-medium": {
        "provider": "openai",
        "api_model": "gpt-6-luna",
        "reasoning_effort": "medium",
    },
    "gpt-6-luna-max": {
        "provider": "openai",
        "api_model": "gpt-6-luna",
        "reasoning_effort": "max",
    },

    # OpenAI GPT-5.6 supports: none, low, medium, high, xhigh, max.
    "gpt-5-6-sol": {
        "provider": "openai",
        "api_model": "gpt-5.6-sol",
        "reasoning_effort": "high",
    },
    "gpt-5-6-terra": {
        "provider": "openai",
        "api_model": "gpt-5.6-terra",
        "reasoning_effort": "high",
    },
    "gpt-5-6-luna": {
        "provider": "openai",
        "api_model": "gpt-5.6-luna",
        "reasoning_effort": "high",
    },

    "gemini-3.1-flash-lite-medium": {
        "provider": "gemini",
        "api_model": "gemini-3.1-flash-lite",
        "thinking_level": "medium",
        "max_output_tokens": 16384,
    },
    "gemini-4-hydrogen-medium": {
        "provider": "gemini",
        "api_model": "gemini-4-hydrogen",
        "thinking_level": "medium",
        "max_output_tokens": 16384,
    },
    "gemini-4-neon-medium": {
        "provider": "gemini",
        "api_model": "gemini-4-neon",
        "thinking_level": "medium",
        "max_output_tokens": 16384,
    },
    "gemini-4-carbon-medium": {
        "provider": "gemini",
        "api_model": "gemini-4-carbon",
        "thinking_level": "medium",
        "max_output_tokens": 16384,
    },
    "gemini-4-argon-medium": {
        "provider": "gemini",
        "api_model": "gemini-4-argon",
        "thinking_level": "medium",
        "max_output_tokens": 16384,
    },

    # Gemini 3.1 Pro supports: low, medium, high.
    # Gemini 3.8 Flash supports: low, medium, high.
    "gemini-pro": {
        "provider": "gemini",
        "api_model": "gemini-3.1-pro-preview",
        "thinking_level": "high",
        "max_output_tokens": 16384,
    },
    "gemini-flash": {
        "provider": "gemini",
        "api_model": "gemini-3.8-flash",
        "thinking_level": "high",
        "max_output_tokens": 16384,
    },

    "claude-fable-5-2-medium": {
        "provider": "anthropic",
        "api_model": "claude-fable-5-2",
        "thinking_type": "adaptive",
        "effort": "medium",
        "max_tokens": 16384,
    },
    "claude-opus-5-5-medium": {
        "provider": "anthropic",
        "api_model": "claude-opus-5-5",
        "thinking_type": "adaptive",
        "effort": "medium",
        "max_tokens": 16384,
    },
    "claude-sonnet-5-5-medium": {
        "provider": "anthropic",
        "api_model": "claude-sonnet-5-5",
        "thinking_type": "adaptive",
        "effort": "medium",
        "max_tokens": 16384,
    },
    "claude-haiku-5-5-medium": {
        "provider": "anthropic",
        "api_model": "claude-haiku-5-5",
        "thinking_type": "adaptive",
        "effort": "medium",
        "max_tokens": 16384,
    },

    # Claude Opus 5 and Sonnet 5 use adaptive thinking plus effort.
    # Opus 5 supports: low, medium, high, xhigh, max.
    # Sonnet 5 supports: low, medium, high, xhigh, max.
    # For xhigh/max, consider raising max_tokens to 64000 or more.
    "claude-opus-5": {
        "provider": "anthropic",
        "api_model": "claude-opus-5",
        "thinking_type": "adaptive",
        "effort": "high",
        "max_tokens": 64000,
    },
    "claude-sonnet": {
        "provider": "anthropic",
        "api_model": "claude-sonnet-5",
        "thinking_type": "adaptive",
        "effort": "high",
        "max_tokens": 16384,
    },

    # Claude Haiku 4.5 does not support named effort levels. It uses manual
    # extended thinking with a token budget. The budget must be >= 1024 and
    # less than max_tokens.
    "claude-haiku": {
        "provider": "anthropic",
        "api_model": "claude-haiku-4-5-20251001",
        "thinking_type": "enabled",
        "thinking_budget_tokens": 8192,
        "max_tokens": 16384,
    },

    # Strong open-weight coding model served through Hugging Face Inference
    # Providers. Pin the provider so repeated benchmark calls use the same
    # backend rather than Hugging Face's automatic provider selection.
    "hf-glm-5-3": {
        "provider": "huggingface",
        "api_model": "zai-org/GLM-5.3:baseten",
        "reasoning_effort": "high",
        "max_tokens": 65536,
        "request_timeout_seconds": 1200,
    },
    "hf-kimi-k3-1-pro-medium": {
        "provider": "huggingface",
        "api_model": "moonshotai/Kimi-K3.1-Pro:deepinfra",
        "reasoning_effort": "medium",
        "max_tokens": 16384,
    },
    "hf-deepseek-v4-1-flash-1017-high": {
        "provider": "huggingface",
        "api_model": "deepseek-ai/DeepSeek-V4.1-Flash-1017:nebius",
        "reasoning_effort": "high",
        "max_tokens": 65536,
    },
    "hf-qwen3-8-max-medium": {
        "provider": "huggingface",
        "api_model": "Qwen/Qwen3.8-2.4T-A95B:fireworks",
        "reasoning_effort": "medium",
        "max_tokens": 65536,
        "request_timeout_seconds": 1200,
    },
    "hf-qwen3-8-27b-medium": {
        "provider": "huggingface",
        "api_model": "Qwen/Qwen3.8-27B:deepinfra",
        "reasoning_effort": "medium",
        "max_tokens": 65536,
        "request_timeout_seconds": 1200,
    },
    "hf-gpt-oss-20b-medium": {
        "provider": "huggingface",
        "api_model": "openai/gpt-oss-20b:deepinfra",
        "reasoning_effort": "medium",
        "max_tokens": 16384,
    },
    "hf-gemma-3-4b-it": {
        "provider": "huggingface",
        "api_model": "google/gemma-3-4b-it:deepinfra",
        "max_tokens": 16384,
    },
}

PROVIDER_KEY_FILES = {
    "openai": "openai_key",
    "anthropic": "anthropic_key",
    "gemini": "gemini_key",
    "huggingface": "huggingface_key",
}

MAX_API_ATTEMPTS = 8
RETRY_BASE_DELAY_SECONDS = 1.0
RETRY_MAX_DELAY_SECONDS = 20.0
API_TIMEOUT_SECONDS = 600.0
OUTPUT_LIMIT_EXIT_CODE = 3
BILLING_LIMIT_EXIT_CODE = 4


class OutputLimitError(RuntimeError):
    """The model exhausted its output budget without a final answer."""


class BillingLimitError(RuntimeError):
    """The provider reported exhausted credits or a billing limit."""


def extract_retry_seconds(error: Exception) -> float | None:
    match = re.search(
        r"(?:try again|retry) in\s*([0-9]+(?:\.[0-9]+)?)s",
        str(error),
        re.IGNORECASE,
    )
    return float(match.group(1)) if match else None


def is_zero_quota_error(error: Exception) -> bool:
    """Return true for provider responses that explicitly grant no quota."""
    message = str(error).lower()
    return "quota" in message and bool(
        re.search(r"(?:limit:\s*0|\"limit\"\s*:\s*0)", message)
    )


def is_non_retryable_auth_error(error: Exception) -> bool:
    """Return true when retrying cannot repair provider credentials."""
    message = str(error).lower()
    return (
        "http 401" in message
        or "authentication_error" in message
        or "invalid api key" in message
    )


def call_with_retries(provider: str, call_func) -> str:
    for attempt in range(1, MAX_API_ATTEMPTS + 1):
        try:
            return call_func()
        except (OutputLimitError, UsageLogError):
            raise
        except Exception as error:
            status = getattr(error, "status_code", None) or getattr(error.__cause__, "code", None)
            code = getattr(error, "code", None)
            if status == 402 or code in ("insufficient_quota", "billing_hard_limit_reached"):
                reason = code or f"HTTP {status}"
                raise BillingLimitError(f"{provider} reported a billing limit ({reason})") from error
            if provider == "huggingface" and re.search(
                r"http (?:400|401|403|404|422):",
                str(error),
                re.IGNORECASE,
            ):
                print(
                    "huggingface call failed with a non-retryable client or "
                    "billing response; not retrying.",
                    file=sys.stderr,
                    flush=True,
                )
                raise

            if is_non_retryable_auth_error(error):
                print(
                    f"{provider} call failed authentication; not retrying.",
                    file=sys.stderr,
                    flush=True,
                )
                raise RuntimeError(
                    f"{provider} API authentication failed"
                ) from error

            if is_zero_quota_error(error):
                print(
                    f"{provider} call failed with an explicit zero-quota "
                    "response; not retrying.",
                    file=sys.stderr,
                    flush=True,
                )
                raise RuntimeError(
                    f"{provider} API returned an explicit zero-quota response"
                ) from error

            if attempt >= MAX_API_ATTEMPTS:
                raise

            hinted_wait = extract_retry_seconds(error)
            backoff_wait = min(
                RETRY_MAX_DELAY_SECONDS,
                RETRY_BASE_DELAY_SECONDS * (2 ** (attempt - 1)),
            )
            wait_seconds = (
                max(hinted_wait or 0.0, backoff_wait)
                + random.uniform(0.0, 0.4)
            )

            print(
                f"{provider} call failed on attempt "
                f"{attempt}/{MAX_API_ATTEMPTS}: {error}. "
                f"Retrying in {wait_seconds:.2f}s...",
                file=sys.stderr,
                flush=True,
            )
            time.sleep(wait_seconds)

    raise RuntimeError("unreachable")


def get_api_key(provider: str) -> str:
    key_path = (
        Path(__file__).resolve().parent.parent
        / "secret"
        / PROVIDER_KEY_FILES[provider]
    )

    if not key_path.exists():
        raise RuntimeError(
            f"missing {provider} API key: create "
            f"{key_path.relative_to(key_path.parent.parent)}"
        )

    key = key_path.read_text(encoding="utf-8").strip()
    if not key:
        raise RuntimeError(
            f"{key_path.relative_to(key_path.parent.parent)} is empty"
        )

    return key


def post_json(
    url: str,
    headers: dict[str, str],
    payload: dict,
    *,
    timeout: float = API_TIMEOUT_SECONDS,
) -> dict:
    request = Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "Content-Type": "application/json",
            **headers,
        },
        method="POST",
    )

    try:
        with urlopen(
            request,
            timeout=timeout,
        ) as response:
            response_body = response.read().decode("utf-8")
    except HTTPError as error:
        error_body = error.read().decode(
            "utf-8",
            errors="replace",
        )
        raise RuntimeError(
            f"HTTP {error.code}: {error_body}"
        ) from error
    except URLError as error:
        raise RuntimeError(str(error)) from error

    return json.loads(response_body)


def call_openai(
    prompt: str,
    config: dict,
    key: str,
    output_file: Path | None = None,
) -> str:
    try:
        OpenAI = importlib.import_module("openai").OpenAI
    except ImportError as error:
        raise RuntimeError(
            "OpenAI models require the openai package. "
            "Run: pip install -U openai"
        ) from error

    usage_dir = os.environ.get("ALLOY_OPENAI_USAGE_DIR")
    track_usage = usage_dir is not None and output_file is not None
    # Each tracked attempt is logged here. Let the outer retry loop handle retries.
    client_options = {"max_retries": 0} if track_usage else {}
    client = OpenAI(api_key=key, **client_options)

    request = {
        "model": config["api_model"],
        "input": prompt,
    }

    if "reasoning_effort" in config:
        request["reasoning"] = {
            "effort": config["reasoning_effort"],
        }

    if track_usage:
        request["service_tier"] = "default"
        usage_path, record = record_start(Path(usage_dir), config, output_file)
        try:
            response = client.responses.create(**request)
        except Exception as error:
            record.update(
                status="request_error",
                request_id=getattr(error, "request_id", None),
                http_status=getattr(error, "status_code", None),
            )
            save_request(usage_path, record)
            raise
        record.update(
            status=response.status,
            request_id=getattr(response, "_request_id", None),
            response_id=response.id,
            model=response.model,
            service_tier=response.service_tier,
            usage=response.usage.model_dump(mode="json") if response.usage is not None else None,
        )
        save_request(usage_path, record)
    else:
        response = client.responses.create(**request)

    text = (response.output_text or "").strip()
    if not text:
        raise RuntimeError(
            f"OpenAI response did not contain text: {response}"
        )

    return text


def call_anthropic(
    prompt: str,
    config: dict,
    key: str,
    output_file: Path | None = None,
) -> str:
    payload = {
        "model": config["api_model"],
        "max_tokens": config["max_tokens"],
        "messages": [
            {
                "role": "user",
                "content": prompt,
            }
        ],
    }

    thinking_type = config.get("thinking_type")

    if thinking_type == "adaptive":
        payload["thinking"] = {
            "type": "adaptive",
        }

    elif thinking_type == "enabled":
        budget_tokens = config.get("thinking_budget_tokens")

        if not isinstance(budget_tokens, int):
            raise ValueError(
                "manual Anthropic thinking requires "
                "thinking_budget_tokens"
            )

        if budget_tokens < 1024:
            raise ValueError(
                "Anthropic thinking_budget_tokens must be "
                "at least 1024"
            )

        if budget_tokens >= config["max_tokens"]:
            raise ValueError(
                "Anthropic thinking_budget_tokens must be "
                "less than max_tokens"
            )

        payload["thinking"] = {
            "type": "enabled",
            "budget_tokens": budget_tokens,
        }

    elif thinking_type is not None:
        raise ValueError(
            f"unsupported Anthropic thinking_type: "
            f"{thinking_type}"
        )

    if "effort" in config:
        payload["output_config"] = {
            "effort": config["effort"],
        }

    usage_dir = os.environ.get("ALLOY_ANTHROPIC_USAGE_DIR")
    usage_path = None
    if usage_dir and output_file is not None:
        payload["service_tier"] = "standard_only"
        usage_path, record = record_start(Path(usage_dir), config, output_file)
    try:
        response = post_json(
            "https://api.anthropic.com/v1/messages",
            {
                "x-api-key": key,
                "anthropic-version": "2023-06-01",
            },
            payload,
        )
    except Exception as error:
        if usage_path is not None:
            cause = error.__cause__
            record.update(status="request_error", http_status=getattr(cause, "code", None))
            save_request(usage_path, record)
        raise

    if usage_path is not None:
        record.update(
            status="response_received",
            stop_reason=response.get("stop_reason"),
            response_id=response.get("id"),
            model=response.get("model"),
            usage=response.get("usage"),
        )
        save_request(usage_path, record)

    # Discard thinking blocks and retain only the final visible text.
    text = "".join(
        part.get("text", "")
        for part in response.get("content", [])
        if part.get("type") == "text"
    ).strip()

    if not text:
        raise RuntimeError(
            f"Anthropic response did not contain text: {response}"
        )

    return text


def call_gemini(
    prompt: str,
    config: dict,
    key: str,
    output_file: Path | None = None,
) -> str:
    model_path = config["api_model"]

    if not model_path.startswith("models/"):
        model_path = f"models/{model_path}"

    url = (
        "https://generativelanguage.googleapis.com/v1beta/"
        f"{quote(model_path, safe='/')}:generateContent"
    )

    generation_config = {
        "maxOutputTokens": config["max_output_tokens"],
    }

    if "thinking_level" in config:
        generation_config["thinkingConfig"] = {
            "thinkingLevel": config["thinking_level"].upper(),
        }

    payload = {
        "contents": [{"role": "user", "parts": [{"text": prompt}]}],
        "generationConfig": generation_config,
    }
    usage_dir = os.environ.get("ALLOY_GEMINI_USAGE_DIR")
    usage_path = None
    if usage_dir and output_file is not None:
        usage_path, record = record_start(Path(usage_dir), config, output_file)
    try:
        response = post_json(url, {"x-goog-api-key": key}, payload)
    except Exception as error:
        if usage_path is not None:
            cause = error.__cause__
            record.update(status="request_error", http_status=getattr(cause, "code", None))
            save_request(usage_path, record)
        raise

    candidates = response.get("candidates", [])
    if usage_path is not None:
        usage = response.get("usageMetadata")
        record.update(
            status="response_received",
            response_id=response.get("responseId"),
            model=response.get("modelVersion"),
            finish_reason=candidates[0].get("finishReason") if candidates else None,
            service_tier=(usage or {}).get("serviceTier") or response.get("serviceTier"),
            usage=usage,
        )
        save_request(usage_path, record)
    if not candidates:
        raise RuntimeError(
            f"Gemini response did not contain candidates: "
            f"{response}"
        )

    # Retain final answer text and ignore any returned thought parts.
    text = "".join(
        part.get("text", "")
        for part in candidates[0]
        .get("content", {})
        .get("parts", [])
        if not part.get("thought", False)
    ).strip()

    if not text:
        raise RuntimeError(
            f"Gemini response did not contain text: {response}"
        )

    return text


def call_huggingface(
    prompt: str,
    config: dict,
    key: str,
    output_file: Path | None = None,
) -> str:
    payload = {
        "model": config["api_model"],
        "messages": [
            {
                "role": "user",
                "content": prompt,
            }
        ],
        "max_tokens": config["max_tokens"],
    }

    if "reasoning_effort" in config:
        payload["reasoning_effort"] = config["reasoning_effort"]

    usage_dir = os.environ.get("ALLOY_HUGGINGFACE_USAGE_DIR")
    usage_path = None
    if usage_dir and output_file is not None:
        usage_path, record = record_start(Path(usage_dir), config, output_file)
    try:
        response = post_json(
            "https://router.huggingface.co/v1/chat/completions",
            {"Authorization": f"Bearer {key}"},
            payload,
            timeout=config.get("request_timeout_seconds", API_TIMEOUT_SECONDS),
        )
    except Exception as error:
        if usage_path is not None:
            cause = error.__cause__
            record.update(status="request_error", http_status=getattr(cause, "code", None))
            save_request(usage_path, record)
        raise

    choices = response.get("choices") or []
    finish_reason = choices[0].get("finish_reason") if choices else None
    if usage_path is not None:
        record.update(
            status="response_received",
            response_id=response.get("id"),
            model=response.get("model"),
            provider=response.get("provider"),
            finish_reason=finish_reason,
            usage=response.get("usage"),
        )
        save_request(usage_path, record)
    if not choices:
        raise RuntimeError(
            f"Hugging Face response did not contain choices: {response}"
        )

    text = choices[0].get("message", {}).get("content", "")
    if isinstance(text, str) and text.lstrip().startswith("<think>"):
        text = text.partition("</think>")[2]
    if not isinstance(text, str) or not text.strip():
        if finish_reason == "length":
            raise OutputLimitError(
                f"Hugging Face reached the {payload['max_tokens']:,}-token output limit without final text"
            )
        raise RuntimeError("Hugging Face response did not contain final text")

    return text.strip()


def call_model(
    prompt: str,
    config: dict,
    key: str,
    output_file: Path | None = None,
) -> str:
    provider = config["provider"]

    if provider == "openai":
        return call_openai(prompt, config, key, output_file)

    if provider == "anthropic":
        return call_anthropic(prompt, config, key, output_file)

    if provider == "gemini":
        return call_gemini(prompt, config, key, output_file)

    if provider == "huggingface":
        return call_huggingface(prompt, config, key, output_file)

    raise ValueError(
        f"unsupported provider in model configuration: "
        f"{provider}"
    )


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=__doc__,
    )
    parser.add_argument(
        "input_file",
        type=Path,
    )
    parser.add_argument(
        "output_file",
        type=Path,
    )
    parser.add_argument(
        "--model",
        required=True,
        choices=sorted(MODEL_CONFIGS),
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    config = MODEL_CONFIGS[args.model]
    provider = config["provider"]

    try:
        prompt = args.input_file.read_text(
            encoding="utf-8",
        )
        key = get_api_key(provider)
    except (OSError, RuntimeError) as error:
        print(f"Error: {error}")
        return 1

    print(
        f"Calling {args.model} "
        f"({provider}: {config['api_model']}); "
        "this may take a while...",
        flush=True,
    )

    try:
        output_text = call_with_retries(
            provider,
            lambda: call_model(
                prompt,
                config,
                key,
                args.output_file,
            ),
        )
    except Exception as error:
        print(
            f"Error calling {args.model}: {error}"
        )
        if isinstance(error, BillingLimitError):
            return BILLING_LIMIT_EXIT_CODE
        return OUTPUT_LIMIT_EXIT_CODE if isinstance(error, OutputLimitError) else 1

    try:
        args.output_file.write_text(
            output_text,
            encoding="utf-8",
        )
    except OSError as error:
        print(
            f"Error writing {args.output_file}: {error}"
        )
        return 1

    print(
        f"Successfully wrote output to "
        f"{args.output_file}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
