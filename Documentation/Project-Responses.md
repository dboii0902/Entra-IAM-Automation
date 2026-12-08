\# Microsoft Entra ID IAM Automation Project

\# Project Responses and Documentation



=================================================

Task 3.1 – Application Registration

=================================================



Application Name:

Contoso-IAM-Automation



Purpose:

The application registration provides an identity for automation scripts to interact securely with Microsoft Graph.



Documented Identifiers:



\- Application Display Name

\- Application (Client) ID

\- Application Object ID

\- Tenant ID

\- Supported Account Type



Explanation:



The Application Registration acts as the blueprint for the application. It stores authentication settings, API permissions, certificates, and application configuration.



The Client ID uniquely identifies the application during authentication.



The Application Object ID identifies the application definition stored in Microsoft Entra ID.



The Tenant ID identifies the Entra tenant in which the application exists.



The Supported Account Type was configured as Single Tenant because the automation solution only operates within a single Microsoft Entra tenant.



=================================================

Task 3.2 – Service Principal

=================================================



Question:

Why is the Application Object ID different from the Service Principal Object ID?



Answer:



The Application Registration represents the blueprint of the application.



The Service Principal represents the tenant-specific instance of the application.



The Application Object ID identifies the application definition.



The Service Principal Object ID identifies the security identity that receives permissions and performs actions within the tenant.



Application Registration

&#x20;       ↓

Blueprint



Service Principal

&#x20;       ↓

Operational Identity



=================================================

Task 3.3 – Microsoft Graph Permissions

=================================================



Question:

Why were Application Permissions used instead of Delegated Permissions?



Answer:



Delegated Permissions require a user to sign in and allow the application to act on behalf of that user.



Application Permissions allow the application to authenticate as itself without a signed-in user.



Because the project required unattended automation and service principal authentication, Application Permissions were selected.



Permissions Granted:



\- User.Read.All

\- User.ReadWrite.All

\- Group.Read.All

\- Group.ReadWrite.All

\- AdministrativeUnit.Read.All

\- AdministrativeUnit.ReadWrite.All

\- RoleManagement.ReadWrite.Directory



=================================================

Task 3.4 – Certificate Authentication

=================================================



Question:

Why use a certificate instead of a client secret?



Answer:



A client secret behaves like a password and can be exposed if stored insecurely.



Certificate authentication uses public/private key cryptography and is more secure.



Benefits:



\- No embedded passwords

\- Better security

\- Recommended by Microsoft

\- Suitable for Enterprise Automation

\- Supports unattended execution



=================================================

Phase 4 – Administrative Units

=================================================



Question:

What is an Administrative Unit?



Answer:



An Administrative Unit is an administrative boundary used to delegate administration over a subset of users and groups.



Administrative Units Created:



\- AU-Finance

\- AU-HR

\- AU-IT



Purpose:



Administrative Units limit administrative authority to a specific scope instead of the entire tenant.



=================================================

Task 4.2 and 4.3

=================================================



Question:

What is the difference between Security Group Membership and Administrative Unit Membership?



Answer:



Security Group Membership is primarily used for access management, licensing, permissions, and organization.



Administrative Unit Membership is used to define administrative boundaries and delegated administration scope.



Membership in a Security Group does not automatically make a user a member of an Administrative Unit.



Membership in an Administrative Unit does not automatically provide access to resources.



Users and Groups must be added separately to Administrative Units.



=================================================

Task 5.1 – Departmental Administrators

=================================================



Administrative Accounts Created:



\- Finance Admin

\- HR Admin

\- IT Admin



Purpose:



The accounts were created to support delegated administration while avoiding the use of Global Administrator privileges.



=================================================

Task 5.3 – Role-Assignable Groups

=================================================



Question:

Why use Role-Assignable Groups?



Answer:



Role-Assignable Groups simplify administration by assigning roles to groups rather than directly to users.



Benefits:



\- Easier administration

\- Improved auditing

\- Simplified user replacement

\- Reduced operational overhead



Groups Created:



\- ROLE-Finance-User-Admins

\- ROLE-HR-User-Admins

\- ROLE-IT-Group-Admins



Special Configuration:



IsAssignableToRole = True



This allows the groups to receive Microsoft Entra administrative roles.



=================================================

Task 5.4 – Delegated Administration

=================================================



Question:

Was the role assigned to the Administrative Unit?



Answer:



No.



The role was assigned to the Role-Assignable Group.



The Administrative Unit acts only as the scope.



Role Assignment Structure:



Principal

&#x20;   ↓

Role-Assignable Group



Role

&#x20;   ↓

User Administrator / Groups Administrator



Scope

&#x20;   ↓

Administrative Unit



Example:



ROLE-Finance-User-Admins

&#x20;       ↓

User Administrator

&#x20;       ↓

AU-Finance



=================================================

Task 5.5 – Delegated Administration Validation

=================================================



Test Performed:



Logged in as Finance Admin.



Validation Results:



SUCCESS



Finance Admin could manage:



\- James Anderson

\- Other Finance users



DENIED



Finance Admin could not manage:



\- Ava Garcia

\- Non-Finance users



Conclusion:



Administrative Unit scoped delegated administration was functioning correctly.



=================================================

Phase 6 – Automation and Lessons Learned

=================================================



Architecture Implemented:



Service Principal

&#x20;       ↓

Certificate Authentication

&#x20;       ↓

Microsoft Graph

&#x20;       ↓

Users

Groups

Administrative Units

Role Groups

Delegated Administration



Key Lessons Learned:



1\. Authentication and Authorization are separate concepts.



2\. Service Principals require both permissions and consent.



3\. Administrative Units enforce least privilege administration.



4\. Security Groups and Administrative Units serve different purposes.



5\. Role Assignable Groups simplify role administration.



6\. Certificate Authentication is preferred for enterprise automation.



7\. Idempotent scripts are essential for production automation.



=================================================

Conclusion

=================================================



This project successfully implemented an end-to-end Identity and Access Management automation solution using Microsoft Entra ID, Microsoft Graph PowerShell, Service Principals, Certificate Authentication, Administrative Units, Role Assignable Groups, and Delegated Administration.



The final solution demonstrated enterprise IAM principles including Role-Based Access Control (RBAC), Least Privilege Administration, Delegated Administration, Identity Governance, and Automated Provisioning.

