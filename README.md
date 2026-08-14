# Terraform Class-1 Topics:

2. Create Azure SP and provide access at Management Group Level.

3. Generate Credentials for SP and set as Env Variables.

4. Understand Terraform Parallelism `terraform apply -parallelism=1`

5. Terraform support Implicit & Explicit dependency.
   - Implicit dependency can be decided by Terraform by default. Eg: VNET Creation
   - User needs to configure Explicit dependency using `depends_on` statement. Eg:
     `depends_on rg2 on rg1`

6. `terraform apply -auto-approve`

7. Terraform remote state in storage account.

8. Terraform state lock testing.

9. List all resources deployed by Terraform with state commands.

   `terraform state list` # List all resources created by Terraform from state file.

   `terraform state pull | jq '.resources[].name' -r`
   # List all resource names in state file.

   `terraform state mv oldname newname`

   Eg:
   `terraform state mv azurerm_resource_group.rg11 azurerm_resource_group.rg11`

10. `terraform destroy -target`

11. `terraform destroy -auto-approve` # Destroys all resources.

12. Terraform variable declaration and Terraform tfvars.


# Terraform Class-2 Topics:

13. Access existing KeyVault using data sources.

14. Deploy NSG and Virtual Machines.

15. Understand Terraform LifeCycle Policies.

16. Terraform Functions
    - Count
    - Length
    - map
    - lookup
    - condition