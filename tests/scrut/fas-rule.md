---
shell: tests/scrut/fixture
---

# Agent hint

`rules/fas/du.cue` tells agents that run `du` what it misses on APFS and which moira
flags answer it. Each case evaluates a PreToolUse payload against the rule alone.

## Setup

`fas_hint` wraps a command in the payload Claude Code sends before a Bash call and prints
the context the rule adds, or `no hint`.

```scrut
$ fas_hint() {
>   jq -nc --arg command "$1" '{
>     session_id: "scrut", transcript_path: "/dev/null", cwd: "/tmp",
>     hook_event_name: "PreToolUse", tool_name: "Bash", tool_input: {command: $command}
>   }' | fas eval --config "$TESTDIR/../../rules/fas" |
>     jq -r '.hookSpecificOutput.additionalContext // "no hint"'
> }
```

## Fires on du

```scrut
$ fas_hint 'du -sh build'
HINT: On APFS `du` charges every clone and hard link in full and cannot see space a snapshot holds. `moira` prints what du prints and takes its flags; add `-S` for each entry's fair share, `-E` for what deleting frees, `-p` for what a snapshot still holds, or `-C` for all of them.
```

```scrut
$ fas_hint 'cd /tmp && du -a build | sort -n' | cut -c1-5
HINT:
```

## Stays quiet otherwise

```scrut
$ fas_hint 'moira -Ss .'
no hint
```

```scrut
$ fas_hint 'echo du'
no hint
```
