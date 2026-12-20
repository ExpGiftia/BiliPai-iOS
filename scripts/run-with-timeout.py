#!/usr/bin/env python3
"""Run a command in its own process group with a hard wall-clock timeout."""

import os
import signal
import subprocess
import sys


def main() -> int:
    if len(sys.argv) < 5 or sys.argv[1] != "--seconds" or sys.argv[3] != "--":
        print("usage: run-with-timeout.py --seconds N -- command ...", file=sys.stderr)
        return 2
    seconds = float(sys.argv[2])
    proc = subprocess.Popen(sys.argv[4:], start_new_session=True)
    try:
        return proc.wait(timeout=seconds)
    except subprocess.TimeoutExpired:
        print(f"Command timed out after {seconds:g}s", file=sys.stderr, flush=True)
        try:
            os.killpg(proc.pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        try:
            proc.wait(timeout=10)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            proc.wait()
        return 124


if __name__ == "__main__":
    raise SystemExit(main())
