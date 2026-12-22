# Searches the Kurz documentation from Raycast on Windows.
# To add it: Raycast Settings > Script Commands > Add Script Directory.
#
# @raycast.schemaVersion 1
# @raycast.title Search Kurz
# @raycast.mode silent
# @raycast.packageName Kurz
# @raycast.description Finds a function, method or topic in the Kurz documentation
# @raycast.argument1 { "type": "text", "placeholder": "sort", "percentEncoded": true }

Start-Process "https://theabdullahsaleem.github.io/kurz/?q=$($args[0])"
