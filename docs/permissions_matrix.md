# Permissions Matrix and Testing Results

## Directory Permission Octals
Strict permissions were applied to the shared directories to enforce the principle of least privilege.

| Directory | Owner | Group | Octal Permission | Owner Rights | Group Rights | Other Rights |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `/shared/dev_data` | `root` | `devs` | **770** | Read, Write, Execute | Read, Write, Execute | None |
| `/shared/finance_data` | `root` | `finance` | **770** | Read, Write, Execute | Read, Write, Execute | None |

*Note: The execute bit (x) is required on directories to allow users to `cd` into them and access contents.*

## Testing Results
To verify the security model, access was tested by switching contexts (`su`).
* **Action:** Switched user to `auditor_user`.
* **Attempt:** Executed `ls /shared/dev_data`.
* **Result:** `Permission denied`. The system successfully blocked the auditor from accessing developer data, proving the `770` octal configuration is functioning as intended. (See `assets/screenshots/permission_denied.png`).