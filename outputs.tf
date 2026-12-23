output "application_owners_id" {
  description = "Map of id values across all application_owners, keyed the same as var.application_owners except keys with no id are omitted"
  value       = { for k, v in azuread_application_owner.application_owners : k => v.id if v.id != null && length(v.id) > 0 }
}
output "application_owners_application_id" {
  description = "Map of application_id values across all application_owners, keyed the same as var.application_owners except keys with no application_id are omitted"
  value       = { for k, v in azuread_application_owner.application_owners : k => v.application_id if v.application_id != null && length(v.application_id) > 0 }
}
output "application_owners_owner_object_id" {
  description = "Map of owner_object_id values across all application_owners, keyed the same as var.application_owners except keys with no owner_object_id are omitted"
  value       = { for k, v in azuread_application_owner.application_owners : k => v.owner_object_id if v.owner_object_id != null && length(v.owner_object_id) > 0 }
}

