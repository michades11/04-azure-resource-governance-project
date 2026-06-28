# Enterprise Azure Resource Governance & RBAC Framework

## 📌 Project Overview
This repository contains an automated, declarative framework designed to provision, tag, and secure multi-environment cloud infrastructures within Microsoft Azure. 

To satisfy corporate compliance and financial isolation requirements, this project implements strict **Zero-Trust isolation** between Production and Development environments. It leverages **Infrastructure as Code (IaC)** via Azure Bicep/ARM templates and automates role assignments to enforce the Principle of Least Privilege (PoLP).

## 🚀 Key Features & Governance Guardrails
*   **Environment Isolation:** Complete structural separation of workloads into dedicated Resource Groups (`prod` vs. `dev`).
*   **Metadata Standardization (Tagging):** Programmatic tagging applied to assets for lifecycle management, cost-center tracking (`CC-9042`), and ownership accountability.
*   **Identity Layer Security (RBAC):** Granular access boundary limiting external developer identities strictly to `Contributor` access within the Development scope, with absolute zero visibility into Production.
*   **Data Integrity Protection (Resource Locks):** Deployment of `CanNotDelete` Azure Resource Locks on production assets to prevent accidental operational destruction.

---

## 📁 Repository Structure
```text
04-azure-resource-governance-project/
├── iac-templates/
│   ├── deploy.sh          # Shell automation script with cross-platform fixes
│   └── main.bicep         # Declarative Azure Bicep/ARM infrastructure blueprint
├── screenshots/
│   ├── screenshot-03-rbac.png  # Terminal verification matrix
│   └── screenshot-04-lock.png  # Production lock validation state
├── rbac-report.md         # Comprehensive security and compliance audit report
└── README.md              # Project documentation (This file)

🛠️ Deployment Technical Insights
Cross-Platform MINGW64 / Git Bash Engineering
During the automation of the deployment pipeline via Git Bash on Windows, two environment quirks were successfully engineered around to ensure continuous integration:

POSIX Path Expansion Bypass: Git Bash natively intercepts forward slashes (/) in arguments (like --scope) and expands them into local Windows directory paths, breaking Azure CLI commands. This is mitigated by injecting the MSYS_NO_PATHCONV=1 environment flag.

Graph API String Sanitization: External user principal names (UPNs) containing hash symbols (#EXT#) are treated as comment line terminals by Bash. The deployment matrix explicitly transitions to using the immutable User Object ID GUID to ensure smooth execution.

⚙️ How to Execute the Deployment
Prerequisites
Azure CLI installed

Authenticated session (az login) targeting Subscription ID 959c8133-3755-4246-8b5a-23aa88e14c4d

Run Automation Script
Navigate to the templates directory and execute the wrapper script:

Bash
cd iac-templates/
chmod +x deploy.sh
./deploy.sh
📊 Verification Audit
To verify the active role assignments within the target architecture, run the following verification sweep:

Bash
az role assignment list --resource-group "ctso-store-dev-eastus-rg" --query "[].{User:principalName, Role:roleDefinitionName}" --output table
Deterministic Output Matrix:
Plaintext
User                                                           Role
-------------------------------------------------------------  -----------
michades2013_gmail.com#EXT#@michades2013gmail.onmicrosoft.com  Contributor
Author: Seyi

Role: Lead Infrastructure & Hardware Repair Engineer

Date: June 2026