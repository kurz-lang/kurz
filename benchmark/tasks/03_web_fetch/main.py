import sys
from concurrent.futures import ThreadPoolExecutor
from urllib.error import HTTPError
from urllib.request import urlopen


def fetch(url):
    try:
        with urlopen(url) as response:
            return f"{url} {response.status} {len(response.read())}"
    except HTTPError as error:
        return f"{url} {error.code} {len(error.read())}"
    except OSError:
        return "failed"


with ThreadPoolExecutor() as pool:
    for line in pool.map(fetch, sys.argv[1:]):
        print(line)
