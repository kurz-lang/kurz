#!/bin/bash

# Searches the AIPL documentation from Raycast on a Mac.
# To add it: Raycast Settings > Script Commands > Add Script Directory.
#
# @raycast.schemaVersion 1
# @raycast.title Search AIPL
# @raycast.mode silent
# @raycast.packageName AIPL
# @raycast.icon 📖
# @raycast.description Finds a function, method or topic in the AIPL documentation
# @raycast.argument1 { "type": "text", "placeholder": "sort", "percentEncoded": true }

open "https://theabdullahsaleem.github.io/AIPL/?q=$1"
