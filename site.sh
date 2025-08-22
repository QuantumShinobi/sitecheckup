#!/bin/bash
# Script: is my internet down?

echo "What do you want to check? (e.g., google.com, 8.8.8.8)"
read target

while true
do
    if ping -q -c 2 -W 1 "$target" > /dev/null; then
        echo "✅ Hey, $target is UP!"
        break
    else
        echo "❌ $target is currently DOWN."
    fi
    sleep 2
done
