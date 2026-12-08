\# Entra IAM Automation Architecture



\## Overview



This project implements an end-to-end Microsoft Entra ID Identity and Access Management (IAM) automation solution using Microsoft Graph PowerShell, Service Principals, Certificate-Based Authentication, Administrative Units, Role-Assignable Groups, and Delegated Administration.



The objective of the solution is to demonstrate how enterprise identity lifecycle management can be automated while enforcing the principles of least privilege and role-based access control (RBAC).



\---



\## High-Level Architecture



```text

&#x20;                    Microsoft Entra ID

&#x20;                             │

&#x20;                             │

&#x20;                   App Registration

&#x20;                             │

&#x20;                             ▼

&#x20;                 Contoso-IAM-Automation

&#x20;                             │

&#x20;                             │

&#x20;                   Service Principal

&#x20;                             │

&#x20;                             ▼

&#x20;              Certificate-Based Authentication

&#x20;                             │

&#x20;                             ▼

&#x20;                    Microsoft Graph API

&#x20;                             │

&#x20;     ┌──────────────────────┼──────────────────────┐

&#x20;     │                      │                      │

&#x20;     ▼                      ▼                      ▼



&#x20;User Provisioning     Security Groups     Administrative Units



&#x20;     │                      │                      │

&#x20;     ▼                      ▼                      ▼



&#x20;Department Users      SG-Finance            AU-Finance

&#x20;                       SG-HR                 AU-HR

&#x20;                       SG-IT                 AU-IT



&#x20;                             │

&#x20;                             ▼



&#x20;                 Role Assignable Groups



&#x20;                             │

&#x20;                             ▼



&#x20;         ROLE-Finance-User-Admins

&#x20;         ROLE-HR-User-Admins

&#x20;         ROLE-IT-Group-Admins



&#x20;                             │

&#x20;                             ▼



&#x20;                 Administrative Roles



&#x20;                             │

&#x20;                             ▼



&#x20;                      Delegated Administration

```



\---



\## Components



\### Application Registration



The App Registration provides an identity for automation operations and stores:



\- Client ID

\- Tenant ID

\- Certificates

\- API Permissions



Application Name:



```text

Contoso-IAM-Automation

```



\---



\### Service Principal



The Service Principal represents the operational identity of the application inside the tenant.



Purpose:



\- Authenticates to Microsoft Graph

\- Executes automation tasks

\- Performs app-only operations



\---



\### Certificate Authentication



The solution uses certificate-based authentication rather than client secrets.



Benefits:



\- Stronger security

\- No password storage

\- Recommended by Microsoft

\- Supports unattended execution



\---



\## User Provisioning



Users are provisioned from:



```text

data/users.csv

```



Departments:



\- Finance

\- Human Resources

\- Information Technology



Automation activities:



\- User creation

\- Department assignment

\- Job title assignment



\---



\## Security Groups



Departmental security groups were created:



```text

SG-Finance

SG-HR

SG-IT

```



Purpose:



\- Resource access

\- Group management

\- Organizational structure



\---



\## Administrative Units



Administrative Units were created to support delegated administration:



```text

AU-Finance

AU-HR

AU-IT

```



Administrative Units define administrative boundaries rather than access boundaries.



\---



\## Administrative Unit Memberships



Users were assigned according to department:



```text

Finance Users

&#x20;   ↓

AU-Finance



HR Users

&#x20;   ↓

AU-HR



IT Users

&#x20;   ↓

AU-IT

```



Groups were added separately:



```text

SG-Finance

&#x20;   ↓

AU-Finance



SG-HR

&#x20;   ↓

AU-HR



SG-IT

&#x20;   ↓

AU-IT

```



\---



\## Role Assignable Groups



Special role-assignable groups were created:



```text

ROLE-Finance-User-Admins

ROLE-HR-User-Admins

ROLE-IT-Group-Admins

```



Configuration:



```text

IsAssignableToRole = True

```



Purpose:



\- Simplify role management

\- Reduce direct user-role assignments

\- Improve administrative scalability



\---



\## Administrative Accounts



Administrative accounts:



```text

Finance Admin

HR Admin

IT Admin

```



These accounts were assigned to their respective role-assignable groups.



\---



\## Delegated Administration



\### Finance



```text

Finance Admin

&#x20;      ↓

ROLE-Finance-User-Admins

&#x20;      ↓

User Administrator

&#x20;      ↓

AU-Finance

```



\### Human Resources



```text

HR Admin

&#x20;     ↓

ROLE-HR-User-Admins

&#x20;     ↓

User Administrator

&#x20;     ↓

AU-HR

```



\### Information Technology



```text

IT Admin

&#x20;     ↓

ROLE-IT-Group-Admins

&#x20;     ↓

Groups Administrator

&#x20;     ↓

AU-IT

```



\---



\## Security Principles Implemented



\### Least Privilege



Administrative permissions are limited to the required scope.



\### Separation of Duties



Each department maintains only the permissions required for its responsibilities.



\### Role-Based Access Control (RBAC)



Roles are granted through role-assignable groups rather than directly to users.



\### Delegated Administration



Administrative authority is scoped to Administrative Units rather than the entire tenant.



\---



\## Outcome



The completed solution demonstrates how Microsoft Entra ID can be used to automate identity management while implementing:



\- RBAC

\- Least Privilege

\- Administrative Units

\- Delegated Administration

\- Service Principal Authentication

\- Microsoft Graph Automation

