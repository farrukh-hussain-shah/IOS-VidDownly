import json
import os
import re
import shutil
import sys

source, target = sys.argv[1], sys.argv[2]
os.makedirs(target, exist_ok=True)

manifest_path = os.path.join(source, "manifest.json")
if not os.path.exists(manifest_path):
    sys.exit(0)

with open(manifest_path) as handle:
    manifest = json.load(handle)

for test in manifest:
    test_name = re.sub(r"[^A-Za-z0-9]+", "", test.get("testIdentifier", "test").split("/")[-1])
    for attachment in test.get("attachments", []):
        exported = attachment["exportedFileName"]
        readable = attachment.get("suggestedHumanReadableName", exported)
        base = re.sub(r"_\d+_[0-9A-F-]{36}", "", os.path.splitext(readable)[0])
        name = base if re.match(r"^(en|lang|pf|gen|app)_", base) else f"{test_name}_{base}"
        extension = os.path.splitext(exported)[1] or ".bin"
        shutil.copy(os.path.join(source, exported), os.path.join(target, re.sub(r"[^A-Za-z0-9_.-]+", "_", name) + extension))
