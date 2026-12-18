import subprocess; r=subprocess.run(["/usr/bin/systemctl","is-active","nginx"],capture_output=True,text=True); print("Service status:",r.stdout.strip())
