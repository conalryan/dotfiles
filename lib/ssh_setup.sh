#!/bin/bash

LABEL="`whoami`-`date +%Y-%m-%d`"

# Generate
echo "Generating..."
ssh-keygen -t rsa -b 2048 -C $LABEL -f ~/.ssh/$LABEL

# Verify
echo "Verifying..."
ssh-keygen -l -E md5 -f ~/.ssh/$LABEL
ssh-keygen -l -f ~/.ssh/$LABEL

# Use
echo "Using..."
ssh-add ~/.ssh/$LABEL

# Config
echo "Host *
  UseKeychain yes
  AddKeysToAgent yes
  IdentityFile ~/.ssh/$LABEL" >> ~/.ssh/config

