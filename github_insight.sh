#!/bin/bash
######################
#Aurthor: Rakibul Hasan
#date : 2026-03-01
#pupose : to get github profile info
########################

USERNAME=$1

if [ -z "$USERNAME" ]; then
  echo "Usage: ./github-insights.sh <github-username>"
  exit 1
fi

API="https://api.github.com/users/$USERNAME"

if [ -z "$GITHUB_TOKEN" ]; then
  RESPONSE=$(curl -s $API)
else
  RESPONSE=$(curl -s -H "Authorization: token $GITHUB_TOKEN" $API)
fi

if echo "$RESPONSE" | jq -e '.message' > /dev/null; then
  echo "User not found!"
  exit 1
fi

NAME=$(echo $RESPONSE | jq -r '.name')
BIO=$(echo $RESPONSE | jq -r '.bio')
FOLLOWERS=$(echo $RESPONSE | jq -r '.followers')
FOLLOWING=$(echo $RESPONSE | jq -r '.following')
REPOS=$(echo $RESPONSE | jq -r '.public_repos')
CREATED=$(echo $RESPONSE | jq -r '.created_at')

REPO_API="https://api.github.com/users/$USERNAME/repos?per_page=100"

if [ -z "$GITHUB_TOKEN" ]; then
  REPO_DATA=$(curl -s $REPO_API)
else
  REPO_DATA=$(curl -s -H "Authorization: token $GITHUB_TOKEN" $REPO_API)
fi

TOTAL_STARS=$(echo $REPO_DATA | jq '[.[].stargazers_count] | add')
TOTAL_FORKS=$(echo $REPO_DATA | jq '[.[].forks_count] | add')


echo "================================="
echo " GitHub Profile Insights"
echo "================================="
echo "Name: $NAME"
echo "Bio: $BIO"
echo "Followers: $FOLLOWERS"
echo "Following: $FOLLOWING"
echo "Public Repos: $REPOS"
echo "Account Created: $CREATED"
echo "================================="

echo "Total Stars: $TOTAL_STARS"
echo "Total Forks: $TOTAL_FORKS"
echo "Top Languages:"
echo $REPO_DATA | jq -r '.[].language' | sort | uniq -c | sort -nr
