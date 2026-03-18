#!/bin/bash

if [ -f /workspace/gitpod-next/.ona/automations.yaml ]; then
  # Register a task that starts services on every environment start/resume
  echo '{
    "tasks": {
      "start-my-services": {
        "name": "Start my services",
        "command": "for svc in dashboard-prod-proxy storybook; do ( until gitpod automations service start \"$svc\" 2>/dev/null; do sleep 2; done ) & done; wait",
        "triggeredBy": ["postEnvironmentStart"]
      }
    }
  }' | gitpod automations update -
fi
