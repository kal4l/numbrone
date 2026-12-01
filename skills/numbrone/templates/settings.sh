# numbrone settings. bin/numbrone reads this file as a shell script, so use shell syntax.

# The command that starts an agent for managers and workers: pi, claude, codex, ...
# It must report its status to Herdr (OSC 7501; pi does), and take its first prompt as
# its last argument, like `pi "<prompt>"`.
AGENT_KIND=pi

# Extra arguments passed to that agent when it starts, before the first prompt.
# For example, a model for managers and workers: AGENT_ARGUMENTS="--model <provider/id>"
# If your agent needs a flag right before its first prompt, put that flag last.
AGENT_ARGUMENTS=""

# Branch new worktrees start from. Empty = the project's current HEAD.
BASE_BRANCH=""

# 1 = managers' blocked/review/done reports are typed into the chief's session.
# 0 = only log them (check with `numbrone status`).
PING_CHIEF=1

# The daily dream (numbrone dream) runs at most once a day, and not before this hour (0-23).
# The chief checks every hour, so the dream lands at the first check after this hour.
DREAM_HOUR=3
