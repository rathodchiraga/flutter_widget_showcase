import json, os, urllib.request, concurrent.futures, sys

BASE = "https://fonts.gstatic.com/s/e/notoemoji/latest/{cp}/{file}"
os.makedirs("gif", exist_ok=True)
os.makedirs("lottie", exist_ok=True)

icons = json.load(open("api.json"))["icons"]

seen = {}
jobs = []
for ic in icons:
    name = ic["tags"][0].strip(":") if ic["tags"] else ic["codepoint"]
    if name in seen:
        name = f"{name}_{ic['codepoint']}"
    seen[name] = True
    cp = ic["codepoint"]
    jobs.append((cp, name))

def fetch(url, path):
    if os.path.exists(path) and os.path.getsize(path) > 0:
        return "skip"
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=30) as r, open(path, "wb") as f:
            f.write(r.read())
        return "ok"
    except Exception as e:
        if os.path.exists(path):
            os.remove(path)
        return f"FAIL {url}: {e}"

def work(job):
    cp, name = job
    r1 = fetch(BASE.format(cp=cp, file="512.gif"), f"gif/{name}.gif")
    r2 = fetch(BASE.format(cp=cp, file="lottie.json"), f"lottie/{name}.json")
    return name, r1, r2

fails = []
with concurrent.futures.ThreadPoolExecutor(max_workers=16) as ex:
    for i, (name, r1, r2) in enumerate(ex.map(work, jobs), 1):
        for r in (r1, r2):
            if r.startswith("FAIL"):
                fails.append(r)
        if i % 100 == 0:
            print(f"{i}/{len(jobs)} done", flush=True)

print(f"Done: {len(jobs)} emojis. Failures: {len(fails)}")
for f in fails:
    print(f)