#!/bin/bash

if [ -f /workspace/gitpod-next/.ona/automations.yaml ]; then
  for svc in dashboard-prod-proxy storybook; do
    (
      until gitpod automations service start "$svc" 2>/dev/null; do
        sleep 2
      done
    ) &
  done
fi
