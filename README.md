# Linux User and Group Security Architecture

## Security Model Overview
This project demonstrates the implementation of a multi-user security model in Linux. By utilizing standard access controls (`chown` and `chmod`), the system ensures that sensitive directories are strictly segregated based on departmental roles.

## User/Group Architecture
* **Groups Created:** `devs`, `finance`
* **Users Created:**
  * `dev_user` (Member of: `devs`)
  * `auditor_user` (Member of: `finance`)
  * `manager_user` (Member of: `devs`, `finance`)

This structure allows the manager to access data across departments while keeping the developer and auditor isolated to their specific domains.