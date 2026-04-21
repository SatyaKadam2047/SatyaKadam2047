#!/bin/bash

# Script to add a collaborator to all repositories owned by the authenticated user
# Usage: ./add-collaborator.sh <username> [permission]
# Permission can be: pull, push, admin, maintain, triage (default: push)

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if GitHub token is set
if [ -z "$GITHUB_TOKEN" ]; then
    echo -e "${RED}Error: GITHUB_TOKEN environment variable is not set${NC}"
    echo "Please set it using: export GITHUB_TOKEN=your_github_token"
    exit 1
fi

# Check if username is provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: GitHub username is required${NC}"
    echo "Usage: $0 <username> [permission]"
    echo "Example: $0 fy23-ssvhankade-star push"
    exit 1
fi

USERNAME="$1"
PERMISSION="${2:-push}"

# Validate permission level
valid_permissions=("pull" "push" "admin" "maintain" "triage")
if [[ ! " ${valid_permissions[@]} " =~ " ${PERMISSION} " ]]; then
    echo -e "${RED}Error: Invalid permission level '${PERMISSION}'${NC}"
    echo "Valid permissions: pull, push, admin, maintain, triage"
    exit 1
fi

echo -e "${YELLOW}Adding ${USERNAME} as collaborator with ${PERMISSION} permission to all repositories...${NC}"
echo ""

# Get all repositories for the authenticated user
repos=$(curl -s -H "Authorization: token $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    "https://api.github.com/user/repos?per_page=100&affiliation=owner" | \
    jq -r '.[].full_name')

if [ -z "$repos" ]; then
    echo -e "${RED}Error: No repositories found or failed to fetch repositories${NC}"
    exit 1
fi

echo -e "${YELLOW}Found repositories:${NC}"
echo "$repos"
echo ""

# Counters
success_count=0
failure_count=0

# Loop through each repository
while IFS= read -r repo; do
    if [ -n "$repo" ]; then
        echo -e "${YELLOW}Processing: ${repo}${NC}"
        
        # Add collaborator
        response=$(curl -s -w "\n%{http_code}" \
            -X PUT \
            -H "Authorization: token $GITHUB_TOKEN" \
            -H "Accept: application/vnd.github.v3+json" \
            "https://api.github.com/repos/$repo/collaborators/$USERNAME" \
            -d "{\"permission\":\"$PERMISSION\"}")
        
        # Extract HTTP code (last line)
        http_code=$(echo "$response" | tail -n1)
        
        if [ "$http_code" = "201" ] || [ "$http_code" = "204" ]; then
            echo -e "${GREEN}✅ Successfully added ${USERNAME} to ${repo}${NC}"
            ((success_count++))
        else
            echo -e "${RED}❌ Failed to add ${USERNAME} to ${repo} (HTTP ${http_code})${NC}"
            echo "$response" | head -n-1
            ((failure_count++))
        fi
        echo ""
    fi
done <<< "$repos"

echo ""
echo -e "${YELLOW}=== Summary ===${NC}"
echo -e "${GREEN}Successful: ${success_count}${NC}"
echo -e "${RED}Failed: ${failure_count}${NC}"
echo ""

if [ $failure_count -eq 0 ]; then
    echo -e "${GREEN}All collaborators added successfully!${NC}"
    exit 0
else
    echo -e "${YELLOW}Some operations failed. Please check the output above.${NC}"
    exit 1
fi
