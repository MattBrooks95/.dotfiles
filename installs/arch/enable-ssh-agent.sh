#!/usr/bin/env bash
systemctl --user enable ssh-agent.service
systemctl --user start ssh-agent.service
