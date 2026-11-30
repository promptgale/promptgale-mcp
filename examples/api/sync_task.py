import os
import requests

res = requests.post(
    "https://promptgale.com/v1/sync/task",
    headers={"Authorization": f"Bearer {os.environ['PROMPTGALE_API_KEY']}"},
    json={
        "taskType": "CHATGPT",
        "payload": {"prompt": "best crm for a small agency", "country": "US", "brand": "Acme"},
    },
    timeout=300,
)
task = res.json()["data"]
print(task["status"], task["result"]["text"][:200])
