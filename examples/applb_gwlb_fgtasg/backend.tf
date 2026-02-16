/*
'Terraform' configuration block type is used to configure some behaviours of Terraform itself, such as requiring a minimum Terraform version to apply your configuration
*/


  #A backend defines where Terraform stores its state data files.
  #(Azure)Store the state as a Blob with the given Key within the Blob Container within the Blob Storage Account:


terraform {

    backend "azurerm" {
      resource_group_name  = "tf-metadata"
      storage_account_name = "alztfstatedatacj"
      container_name       = "terraform-state-common"
      key                  = "Fortigate_NVA.tfstate" #Name of the blob

   }
} 
