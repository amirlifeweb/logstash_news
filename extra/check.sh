#!/usr/bin/env bash

PORT=5672

for IP in $(grep "_HOST" variables.env | cut -d "=" -f2); do
    echo $IP
    VAR=$(nc -z -v $IP $PORT 2>&1)
    if echo $VAR | grep -v -q "succeeded"; then
        echo $VAR
        echo ""
    fi
done
