\# Entra IAM Automation



\## Overview



This project demonstrates end-to-end Microsoft Entra ID Identity and Access Management (IAM) automation using Microsoft Graph PowerShell, Service Principal authentication, Administrative Units, Role-Assignable Groups, and Delegated Administration.



\## Project Objectives



\- Automate user provisioning

\- Automate security group creation

\- Automate group membership assignment

\- Automate Administrative Unit management

\- Automate role-assignable group creation

\- Implement Administrative Unit scoped delegated administration

\- Authenticate using a Service Principal and certificate



\## Technologies Used



\- Microsoft Entra ID

\- Microsoft Graph PowerShell SDK

\- PowerShell 7

\- Service Principals

\- Certificate Authentication

\- Git

\- GitHub



\## Solution Architecture



Service Principal

→ Certificate Authentication

→ Microsoft Graph

→ User Provisioning

→ Group Management

→ Administrative Units

→ Role Assignable Groups

→ AU Scoped Delegated Administration



\## Administrative Units



\- AU-Finance

\- AU-HR

\- AU-IT



\## Security Groups



\- SG-Finance

\- SG-HR

\- SG-IT



\## Role Assignable Groups



\- ROLE-Finance-User-Admins

\- ROLE-HR-User-Admins

\- ROLE-IT-Group-Admins



\## Delegated Administration



Finance Admin

→ User Administrator

→ AU-Finance



HR Admin

→ User Administrator

→ AU-HR



IT Admin

→ Groups Administrator

→ AU-IT



\## Key Learning Outcomes



\- RBAC

\- Administrative Units

\- Service Principal Authentication

\- Microsoft Graph Automation

\- Delegated Administration

\- Least Privilege Access

\- Identity Governance



\## Automation Results



The IAM automation solution was executed successfully using a Service Principal and certificate-based authentication.



\### Successful Automations



\- Bulk User Provisioning

\- Security Group Creation

\- Department-Based Group Assignment

\- Administrative Unit Creation

\- Administrative Unit Membership Assignment

\- Group-to-AU Assignment

\- Department Administrator Provisioning

\- Role Assignable Group Creation

\- Administrator Role Group Assignment

\- AU Scoped Delegated Administration

\- Reporting and Audit Output



\### Validation Results



The automation was rerun multiple times to validate idempotency.



Results:



\- Existing users were detected and skipped.

\- Existing groups were detected and skipped.

\- Existing Administrative Units were detected and skipped.

\- Existing role assignments were detected and skipped.

\- No duplicate objects were created.



\### Authentication Model



App Registration

→ Service Principal

→ Certificate Authentication

→ Microsoft Graph

→ Entra ID Automation



Authentication Type:



```text

AppOnly

```



Credential Type:



```text

ClientCertificate

```



Evidence of successful execution is available in:



```text

Reports/IAM-Automation-Success-Log.txt

```

## Project Status

✅ User Provisioning Automation

✅ Security Group Automation

✅ Administrative Unit Automation

✅ Service Principal Authentication

✅ Certificate-Based Authentication

✅ Role Assignable Groups

✅ Delegated Administration

✅ Microsoft Graph Automation


## Solution Architecture

```text
App Registration
        ↓
Service Principal
        ↓
Certificate Authentication
        ↓
Microsoft Graph
        ↓
User Provisioning
        ↓
Security Groups
        ↓
Administrative Units
        ↓
Role Assignable Groups
        ↓
Delegated Administration
```

## Automation Results

The automation was executed successfully using:

- App Registration
- Service Principal
- Certificate Authentication
- Microsoft Graph PowerShell

The automation is fully rerunnable and idempotent.

The following validations were confirmed:

- Existing users are detected and skipped
- Existing groups are detected and skipped
- Existing Administrative Units are detected and skipped
- Existing role assignments are detected and skipped

Execution logs are available in:

```text
Reports/IAM-Automation-Success-Log.txt
```
