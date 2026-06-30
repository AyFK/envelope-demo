#!/bin/bash

cleanup() {
    echo "Stopping all containers"
    # explicitly stop the services with a 0-second timeout
    nerdctl compose -f compose.yml stop -t 0

    echo "Removing containers"
    nerdctl compose -f compose.yml down
    exit

    #pkill -9 -f nerdctl
}

# trap signals
trap cleanup INT TERM EXIT

# run the compose stack
nerdctl compose -f compose.yml up
