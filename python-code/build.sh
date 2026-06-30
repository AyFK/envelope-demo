#!/bin/bash

# get latest reachable git tag, default to 0.0.0 if repo has no tags
TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "0.0.0")

# build image with correct tag
nerdctl build -t envelope-demo-python:${TAG} .
