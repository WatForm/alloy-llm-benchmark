#!/usr/bin/env python3
"""Rebuild per-run costs from recorded API usage."""

from __future__ import annotations

import argparse
import fcntl
from pathlib import Path
import sys

from final_run import (
    COST_REPORTS,
    DEFAULT_CAMPAIGN_ROOT,
    campaign_state_dir,
    load_manifest,
    resolve_repo_path,
    write_model_costs,
)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=DEFAULT_CAMPAIGN_ROOT)
    args = parser.parse_args()
    root = resolve_repo_path(Path(__file__).resolve().parent.parent, args.root)
    state_dir = campaign_state_dir(root)
    manifest_path = state_dir / "manifest.json"
    if not manifest_path.is_file():
        raise RuntimeError(f"No campaign manifest found at {manifest_path}")

    with (state_dir / ".campaign.lock").open("a+", encoding="utf-8") as lock:
        try:
            fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise RuntimeError(f"Another command is using the campaign at {root}") from None
        manifest = load_manifest(manifest_path)
        for model in manifest["models"]:
            if manifest["model_configs"][model]["provider"] in COST_REPORTS:
                print(write_model_costs(root, manifest, model))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, RuntimeError, ValueError, KeyError) as error:
        print(f"Error: {error}", file=sys.stderr)
        raise SystemExit(1)
