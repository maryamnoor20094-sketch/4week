# W09-D01 — Linux Accounts, Permissions, and Least Privilege

## Lab Environment
- Machine: HP ProBook 6570b
- Distribution: Linux Mint 22.3 Zena

## Commands Used
- whoami: identifies the current user.
- id: displays user ID and group memberships.
- getent passwd: lists account information.
- getent group: lists groups.
- sudo -l: displays permitted administrative commands.
- getent group sudo: displays sudo group membership.
- ls -l: displays file permissions and ownership.
- chmod: changes file permissions.

## Permission Comparison

| Permission | Owner | Group | Others |
|---|---|---|---|
| 600 | Read/write | None | None |
| 644 | Read/write | Read | Read |
| 640 | Read/write | Read | None |

## Practice
Created private.txt and shared.txt in ~/w09d01-permissions.
Set private.txt to 600.
Set shared.txt to 644, tested 640, and restored it to 644.

## Least-Privilege Recommendations
1. Give users only the permissions needed for their work.
2. Review sudo access regularly and avoid unnecessary administrator privileges.
3. Restrict sensitive files so unrelated users cannot access them.

## Conclusion
Reviewed Linux accounts, groups, administrative access, and file permissions using a dedicated practice directory.
