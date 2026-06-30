#!/bin/bash

# User and Group Verification Script
# This script queries system files to verify that the required users and groups were created successfully.

echo "========== CHECKING GROUPS =========="
# Search the /etc/group file for our newly created groups
grep -E '^devs:|^finance:' /etc/group

echo ""
echo "========== CHECKING USERS =========="
# Search the /etc/passwd file for our newly created users
grep -E '^dev_user:|^auditor_user:|^manager_user:' /etc/passwd

echo ""
echo "========== CHECKING GROUP MEMBERSHIPS =========="
# Use the groups command to verify specific assignments
echo "dev_user belongs to: $(groups dev_user)"
echo "auditor_user belongs to: $(groups auditor_user)"
echo "manager_user belongs to: $(groups manager_user)"

echo ""
echo "Verification complete."