#!/bin/bash
# Neuro-AI Research System → GitHub Project Sync Script
# Usage: ./sync_to_github.sh [project_name] [commit_message]

WORKSPACE="/Users/ohkyungjin/github/neuro-ai-research-system/.claude/workspace"
GITHUB_BASE="/Users/ohkyungjin/github"

# Project mapping
declare -A PROJECT_MAP=(
    ["anxiety"]="anxiedy-pessimism"
    ["event"]="anxiedy-pessimism"
    ["pessimism"]="anxiedy-pessimism"
    ["fmri"]="neuro-ai-research-system"
    ["vit"]="neuro-ai-research-system"
    ["transformer"]="neuro-ai-research-system"
    ["ai-co-scientist"]="ai-co-scientist"
)

# Get project name
PROJECT=${1:-"neuro-ai-research-system"}
COMMIT_MSG=${2:-"docs: sync research outputs from neuro-ai system"}

# Resolve project alias
for key in "${!PROJECT_MAP[@]}"; do
    if [[ "$PROJECT" == *"$key"* ]]; then
        PROJECT="${PROJECT_MAP[$key]}"
        break
    fi
done

TARGET="$GITHUB_BASE/$PROJECT"

echo "🔄 Syncing to: $TARGET"

# Create directories if needed
mkdir -p "$TARGET/docs/hypotheses"
mkdir -p "$TARGET/docs/papers"
mkdir -p "$TARGET/docs/critiques"
mkdir -p "$TARGET/src/experiments"

# Sync hypotheses
if [ -d "$WORKSPACE/hypotheses" ]; then
    cp -r "$WORKSPACE/hypotheses/"* "$TARGET/docs/hypotheses/" 2>/dev/null
    echo "✅ Hypotheses synced"
fi

# Sync papers
if [ -d "$WORKSPACE/papers" ]; then
    cp -r "$WORKSPACE/papers/"* "$TARGET/docs/papers/" 2>/dev/null
    echo "✅ Papers synced"
fi

# Sync experiments
if [ -d "$WORKSPACE/experiments" ]; then
    cp -r "$WORKSPACE/experiments/"* "$TARGET/src/experiments/" 2>/dev/null
    echo "✅ Experiments synced"
fi

# Git commit (optional)
read -p "Git commit and push? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd "$TARGET"
    git add .
    git commit -m "$COMMIT_MSG"
    git push origin main
    echo "✅ Pushed to GitHub"
fi

echo "🎉 Sync complete!"
