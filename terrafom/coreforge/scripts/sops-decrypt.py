#!/usr/bin/env python3
"""Decrypt a SOPS file and return it through Terraform's external data protocol."""

import json
import os
import subprocess
import sys


def fail(message: str, exit_code: int = 1) -> None:
    print(message, file=sys.stderr)
    raise SystemExit(exit_code)


def main() -> None:
    try:
        query = json.load(sys.stdin)
    except (json.JSONDecodeError, TypeError) as error:
        fail(f"invalid external data query: {error}")

    source_file = query.get("source_file")
    if not isinstance(source_file, str) or not source_file:
        fail("query must contain a non-empty source_file string")

    sops_binary = os.environ.get("SOPS_BIN", "sops")

    try:
        result = subprocess.run(
            [sops_binary, "--decrypt", source_file],
            check=False,
            capture_output=True,
            text=True,
        )
    except FileNotFoundError:
        fail(f"SOPS executable not found: {sops_binary}")

    if result.returncode != 0:
        fail(result.stderr.strip() or f"SOPS exited with status {result.returncode}")

    json.dump({"raw": result.stdout}, sys.stdout)


if __name__ == "__main__":
    main()
