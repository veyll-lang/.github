#!/usr/bin/env bash
set -euo pipefail

ORG="${1:-veyll-lang}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULESET_FILE="${2:-$SCRIPT_DIR/../rulesets/default-branch-protection.json}"

RULESET_NAME="$(jq -r '.name' "$RULESET_FILE")"

gh repo list "$ORG" --no-archived --limit 100 --json name,visibility,defaultBranchRef \
  | jq -c '.[]' \
  | while read -r repo; do
      name="$(echo "$repo" | jq -r '.name')"
      visibility="$(echo "$repo" | jq -r '.visibility')"
      branch="$(echo "$repo" | jq -r '.defaultBranchRef.name // empty')"

      if [[ -z "$branch" ]]; then
        echo "SKIP $ORG/$name (no default branch yet)"
        continue
      fi

      if existing_json="$(gh api "repos/$ORG/$name/rulesets" 2>/dev/null)"; then
        existing_id="$(echo "$existing_json" | jq -r --arg rn "$RULESET_NAME" '.[] | select(.name == $rn) | .id' | head -n1)"
        if [[ -n "$existing_id" ]]; then
          if gh api -X PUT "repos/$ORG/$name/rulesets/$existing_id" --input "$RULESET_FILE" >/dev/null; then
            echo "UPDATED $ORG/$name (ruleset id $existing_id, branch $branch)"
          else
            echo "WARN: failed updating ruleset on $ORG/$name ($visibility)"
          fi
        else
          if created_id="$(gh api -X POST "repos/$ORG/$name/rulesets" --input "$RULESET_FILE" --jq '.id' 2>/dev/null)"; then
            echo "CREATED $ORG/$name (ruleset id $created_id, branch $branch)"
          else
            echo "WARN: failed creating ruleset on $ORG/$name ($visibility)"
          fi
        fi
      else
        echo "WARN: cannot read rulesets for $ORG/$name ($visibility)"
      fi
    done
