#!/usr/bin/env python3
import argparse, random
from datetime import datetime, timedelta
from pathlib import Path

USER_AGENTS = [
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124 Safari/537.36",
    "Mozilla/5.0 (Macintosh; Intel Mac OS X 13_2) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16 Safari/605.1.15",
    "curl/8.1.2",
    "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:125.0) Gecko/20100101 Firefox/125.0",
]

URLS = [
    "/", "/index.html", "/products", "/products/1", "/products/2", "/cart", "/checkout",
    "/search?q=hadoop", "/search?q=spark", "/blog/hadoop-admin", "/blog/yarn-capacity",
]

REFERRERS = ["-", "https://www.google.com/", "https://www.bing.com/", "https://twitter.com/", "-", "https://example.com/partners"]
STATUSES = [200,200,200,200,201,204,301,302,400,401,403,404,500,502,503]
METHODS = ["GET","GET","GET","POST","HEAD"]

def random_ip():
    import random
    return ".".join(str(random.randint(1, 255)) for _ in range(4))

def gen_line(ts):
    import random
    ip = random_ip()
    dt = ts.strftime("%d/%b/%Y:%H:%M:%S %z")
    method = random.choice(METHODS)
    url = random.choice(URLS)
    status = random.choice(STATUSES)
    size = random.randint(200, 50000)
    ref = random.choice(REFERRERS)
    ua = random.choice(USER_AGENTS)
    return f'{ip} - - [{dt}] "{method} {url} HTTP/1.1" {status} {size} "{ref}" "{ua}"\n'

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lines", type=int, default=100000)
    ap.add_argument("--out", type=str, default="/tmp/logs")
    ap.add_argument("--start-hours-ago", type=int, default=4)
    args = ap.parse_args()

    outdir = Path(args.out); outdir.mkdir(parents=True, exist_ok=True)
    base = datetime.now().astimezone() - timedelta(hours=args.start_hours_ago)

    lines_per_file = max(10000, args.lines // 10)
    written = 0; idx = 0
    while written < args.lines:
        n = min(lines_per_file, args.lines - written)
        ts = base
        with open(outdir / f"access_log_{idx:04d}.log", "w") as f:
            for _ in range(n):
                f.write(gen_line(ts))
                ts += timedelta(seconds=random.randint(0, 2))
        written += n; idx += 1
    print(f"Wrote {written} lines across {idx} files into {outdir}")

if __name__ == "__main__":
    main()
