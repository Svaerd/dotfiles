#!/bin/sh
CURRENT=$(umbriel workspaces --json | jq -r '.[] | select(.focused) | .name')
if [ "$CURRENT" = "communications" ]; then
  umbriel msg workspace-next
else
  umbriel msg workspace-switch communications
fi
