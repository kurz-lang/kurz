#!/bin/bash

# Searches the Kurz documentation from Raycast on a Mac.
# To add it: Raycast Settings > Script Commands > Add Script Directory.
#
# @raycast.schemaVersion 1
# @raycast.title Search Kurz
# @raycast.mode silent
# @raycast.packageName Kurz
# @raycast.icon 📖
# @raycast.description Finds a function, method or topic in the Kurz documentation
# @raycast.argument1 { "type": "text", "placeholder": "sort", "percentEncoded": true }

open "https://theabdullahsaleem.github.io/kurz/?q=$1"
