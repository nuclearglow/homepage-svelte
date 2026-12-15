#!/usr/bin/env bash
set -euo pipefail

: "${LOCAL_PATH:?}" "${REMOTE_SERVER:?}" "${REMOTE_USERNAME:?}" "${REMOTE_PATH:?}"

# non-interactive ssh: detect dead connections instead of hanging forever
SSH_OPTS=(-o ConnectTimeout=15 -o ServerAliveInterval=15 -o ServerAliveCountMax=4)

# do not run --delete with an empty or missing build folder
[ -f "${LOCAL_PATH}index.html" ] || { echo "Error: ${LOCAL_PATH}index.html not found. Run the build first." >&2; exit 1; }

# DRY_RUN=1 shows the changes and does not change the server
RSYNC_OPTS=(--archive --verbose --human-readable --delete)
[ "${DRY_RUN:-0}" = "1" ] && RSYNC_OPTS+=(--dry-run)

# deploy files. The uploads folder is protected: --delete does not remove it.
rsync "${RSYNC_OPTS[@]}" --filter 'protect /uploads/' \
	-e "ssh ${SSH_OPTS[*]}" "$LOCAL_PATH" "$REMOTE_USERNAME@$REMOTE_SERVER:$REMOTE_PATH"
