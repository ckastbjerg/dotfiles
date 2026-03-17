#!/bin/bash

# Auto-start personal services in gitpod-next environments
if [ -f /workspace/gitpod-next/.ona/automations.yaml ]; then
  (
    # Wait for automations to be ready, then start services
    sleep 10
    gitpod automations service start dashboard-prod-proxy 2>/dev/null
    gitpod automations service start storybook 2>/dev/null
  ) &
fi
