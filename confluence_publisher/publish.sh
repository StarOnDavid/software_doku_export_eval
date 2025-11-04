#!/bin/bash

# Simple wrapper script for publishing to Confluence using Docker
# This script provides a convenient way to publish without docker-compose

set -e

# Check if .env file exists
if [ ! -f .env ]; then
    echo "Error: .env file not found!"
    echo "Please copy .env.example to .env and configure your Confluence settings."
    exit 1
fi

# Load environment variables from .env
export $(cat .env | grep -v '^#' | xargs)

# Check required variables
if [ -z "$ROOT_CONFLUENCE_URL" ] || [ -z "$USERNAME" ] || [ -z "$PASSWORD" ] || [ -z "$SPACE_KEY" ] || [ -z "$ANCESTOR_ID" ]; then
    echo "Error: Required environment variables are missing!"
    echo "Please ensure the following are set in .env:"
    echo "  - ROOT_CONFLUENCE_URL"
    echo "  - USERNAME"
    echo "  - PASSWORD"
    echo "  - SPACE_KEY"
    echo "  - ANCESTOR_ID"
    exit 1
fi

# Default version if not specified
PUBLISHER_VERSION=${PUBLISHER_VERSION:-0.19.0}

echo "Publishing to Confluence..."
echo "  URL: $ROOT_CONFLUENCE_URL"
echo "  Space: $SPACE_KEY"
echo "  Ancestor: $ANCESTOR_ID"
echo ""

# Run the Docker container
docker run --rm \
    -v "$(pwd)/test_pages:/var/asciidoc-root-folder:ro" \
    -e ROOT_CONFLUENCE_URL="$ROOT_CONFLUENCE_URL" \
    -e USERNAME="$USERNAME" \
    -e PASSWORD="$PASSWORD" \
    -e SPACE_KEY="$SPACE_KEY" \
    -e ANCESTOR_ID="$ANCESTOR_ID" \
    -e SOURCE_ENCODING="${SOURCE_ENCODING:-UTF-8}" \
    -e PUBLISHING_STRATEGY="${PUBLISHING_STRATEGY:-APPEND_TO_ANCESTOR}" \
    -e ORPHAN_REMOVAL_STRATEGY="${ORPHAN_REMOVAL_STRATEGY:-KEEP_ORPHANS}" \
    -e VERSION_MESSAGE="${VERSION_MESSAGE:-Published from AsciiDoc}" \
    -e NOTIFY_WATCHERS="${NOTIFY_WATCHERS:-true}" \
    -e SKIP_SSL_VERIFICATION="${SKIP_SSL_VERIFICATION:-false}" \
    "confluencepublisher/confluence-publisher:$PUBLISHER_VERSION"

echo ""
echo "Publishing completed!"
