import subprocess
import logging
from pathlib import Path

LOG = Path.home() / "devsecops-training/python-backend/operations-toolkit/logs/service-health.log"
logging.basicConfig(filename=LOG, level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")

for service in ["ssh", "nginx", "cron"]:
    try:
        result = subprocess.run(["/usr/bin/systemctl", "is-active", service], capture_output=True, text=True, timeout=10)
        status = result.stdout.strip() or result.stderr.strip()
        if status == "active":
            print(f"OK: {service} is active")
            logging.info("%s is active", service)
        else:
            print(f"WARNING: {service} is {status}")
            logging.warning("%s is %s", service, status)
    except (FileNotFoundError, subprocess.TimeoutExpired, Exception) as error:
        print(f"ERROR: {service}: {error}")
        logging.exception("Could not check %s", service)
