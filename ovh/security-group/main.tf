# Each module declares its own tag metadata.
# jscpd:ignore-start
locals {
  # OVH does not support tags for this resource yet.
  # tflint-ignore: terraform_unused_declarations
  interpolated_tags = merge({
    "Name"           = var.name,
    "Customer"       = var.customer,
    "ManagedBy"      = "Terraform",
    "LastModifiedAt" = time_static.last_update.rfc3339,
    },
    var.tags
  )
}
# jscpd:ignore-end

resource "time_static" "last_update" {
}
