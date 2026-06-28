# Azure RBAC & Resource Governance Implementation Report

**Project:** E-Commerce Platform Governance Framework  
**Engineer:** Seyi (Lead Infrastructure & Hardware Repair Engineer)  
**Date:** June 2026  
**Status:** Completed & Verified  

---

## 1. Executive Summary
This report documents the security architecture and governance guardrails established for the `ctso-store` e-commerce cloud infrastructure. To enforce organizational compliance, security, and financial isolation, two distinct environments (Development and Production) were separated into isolated Resource Groups. 

To maintain a strict **Zero-Trust** posture, Role-Based Access Control (RBAC) was engineered to restrict external developer access exclusively to the development environment, preventing unauthorized changes to production systems.

---

## 2. Resource Management & Identity Scope
The infrastructure scope consists of the following components mapped inside Azure:

| Resource / Identity Component | Identifier / Scope Path |
| :--- | :--- |
| **Subscription ID** | `959c8133-3755-4246-8b5a-23aa88e14c4d` |
| **Production Resource Group** | `ctso-store-prod-eastus-rg` |
| **Development Resource Group** | `ctso-store-dev-eastus-rg` |
| **Developer Identity (UPN)** | `michades2013_gmail.com#EXT#@michades2013gmail.onmicrosoft.com` |
| **Developer Object ID** | `8e6dab99-4d2b-4319-b0b2-b6e4314b0b7a` |

---

## 3. RBAC Engineering Strategy & Implementation
The external developer require full modification capabilities to build, test, and iterate on resources, but must be completely blocked from seeing or touching production assets. 

### Role Mapping Decision
* **Assigned Role:** `Contributor`
* **Target Scope:** `/subscriptions/959c8133-3755-4246-8b5a-23aa88e14c4d/resourceGroups/ctso-store-dev-eastus-rg`
* **Justification:** The `Contributor` role grants full management capabilities over all resources within the development resource group but prevents the identity from managing access rights (which is reserved for `User Access Administrator` or `Owner`), satisfying the Principle of Least Privilege (PoLP).

### Automated Deployment Enhancements
During the script automation phase in a Windows-based `MINGW64 / Git Bash` shell, two critical cross-platform parsing anomalies were identified and permanently resolved inside the `deploy.sh` script:
1. **Graph API Filter Sanitization:** The Entra ID external user principal name contains a hash symbol (`#EXT#`), which Git Bash natively treats as a code comment line terminal. The script was updated to use the developer's immutable **Object ID GUID** to ensure flawless execution.
2. **POSIX Path Conversion Bypass:** Git Bash automatically intercepts any parameter beginning with a forward slash (`/`) and expands it into a local Windows directory path. To prevent Azure from rejecting the scope argument, the command was prefixed with `MSYS_NO_PATHCONV=1` to preserve raw Azure Resource Manager (ARM) formatting.

```bash
# Production-ready automated RBAC provisioning routine
MSYS_NO_PATHCONV=1 az role assignment create \
  --assignee-object-id "8e6dab99-4d2b-4319-b0b2-b6e4314b0b7a" \
  --assignee-principal-type "User" \
  --role "Contributor" \
  --scope "/subscriptions/959c8133-3755-4246-8b5a-23aa88e14c4d/resourceGroups/ctso-store-dev-eastus-rg"