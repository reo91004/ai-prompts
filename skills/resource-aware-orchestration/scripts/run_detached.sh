#!/usr/bin/env bash
# Start a long command outside the agent session so it survives the session ending.
# The run directory receives: command, started_at, pid, log, and exit_code when the command ends, plus unit when the run
# became its own systemd user service.
# From Codex it also records codex_thread and, after exit_code, wakes that session unless its turn
# already read wait_run.sh's report, retrying for about a day (wake.log). RUN_WAKE_THREAD overrides
# the thread to wake; an empty value disables the wake. On macOS the run keeps the machine from idle sleep.
set -euo pipefail
[ "$#" -ge 3 ] && [ "$2" = -- ] || { echo "Usage: run_detached.sh <run-dir> -- <command> [args...]" >&2; exit 2; }
wake_thread="${RUN_WAKE_THREAD-${CODEX_THREAD_ID:-}}"
if [ -n "$wake_thread" ] && [ -n "${CODEX_SANDBOX:-}" ]; then
  echo "The Codex sandbox blocks the completion wake. Rerun this launch outside the sandbox (escalated), or set RUN_WAKE_THREAD= and wait in the turn with wait_run.sh." >&2
  exit 3
fi
mkdir -p "$1"
dir="$(cd "$1" && pwd)"
shift 2
[ ! -e "$dir/pid" ] || { echo "$dir already holds a run; use a new attempt directory." >&2; exit 1; }
printf '%q ' "$@" > "$dir/command"
echo >> "$dir/command"
date -u +%Y-%m-%dT%H:%M:%SZ > "$dir/started_at"
[ -z "$wake_thread" ] || echo "$wake_thread" > "$dir/codex_thread"
wake="$(cd "$(dirname "$0")" && pwd)/wake_codex.py"
# A Linux agent host may adopt orphans (a child subreaper) and kill its whole descendant tree when the session closes, and
# may tear down its cgroup too; a new session or a scope does not escape either. Where systemd-run reaches a user manager
# the run is therefore a transient user service, a child of that manager in its own cgroup, named in unit. Otherwise
# (macOS, a sandbox without the user bus) start_new_session alone keeps the agent's process-group signals off the run.
python3 - "$dir" "$wake" "$@" <<'PY'
import os, re, shutil, subprocess, sys, time
run_dir, wake, command = sys.argv[1], sys.argv[2], sys.argv[3:]
env = dict(os.environ, RUN_WAKE_SCRIPT=wake)
log = os.path.join(run_dir, "log")
script = ('"$@"; echo $? > "$0/exit_code.tmp"; mv "$0/exit_code.tmp" "$0/exit_code"; '
          '[ ! -s "$0/codex_thread" ] || python3 -I "$RUN_WAKE_SCRIPT" "$0" >> "$0/wake.log" 2>&1')
argv = ["bash", "-c", script, run_dir, *command]
unit = re.sub(r"[^A-Za-z0-9_.-]", "_", "-".join(run_dir.split("/")[-2:]))[-80:] + f"-{int(time.time())}-{os.getpid()}"
# A service starts with the manager's environment and directory, so the caller's are passed explicitly.
setenv = [f"--setenv={k}={v}" for k, v in env.items() if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", k)]
if shutil.which("systemd-run") and subprocess.run(
        ["systemd-run", "--user", "--quiet", "--collect", "--same-dir", f"--unit={unit}",
         f"--property=StandardOutput=append:{log}", f"--property=StandardError=append:{log}", *setenv, *argv],
        stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0:
    with open(os.path.join(run_dir, "unit"), "w") as handle:
        handle.write(f"{unit}.service\n")
    pid = subprocess.run(["systemctl", "--user", "show", "-p", "MainPID", "--value", f"{unit}.service"],
                         capture_output=True, text=True, check=True).stdout.strip()
else:
    with open(log, "ab") as handle:
        pid = subprocess.Popen(argv, env=env, stdin=subprocess.DEVNULL, stdout=handle, stderr=handle,
                               start_new_session=True).pid
with open(os.path.join(run_dir, "pid"), "w") as handle:
    handle.write(f"{pid}\n")
if shutil.which("caffeinate"):
    # macOS idle sleep would pause the run and its wake; -w ends the assertion when the wrapper exits.
    subprocess.Popen(["caffeinate", "-i", "-w", str(pid)], stdin=subprocess.DEVNULL,
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
PY
scope=""; [ ! -e "$dir/unit" ] || scope=" in $(cat "$dir/unit")"
echo "started pid $(cat "$dir/pid")$scope; wait with: $(dirname "$0")/wait_run.sh '$dir'"
