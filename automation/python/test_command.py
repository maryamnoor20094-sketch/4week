import subprocess; r=subprocess.run(["systemctl","is-active","nginx"],capture_output=True,text=True); print("Service status:",r.stdout.strip())
