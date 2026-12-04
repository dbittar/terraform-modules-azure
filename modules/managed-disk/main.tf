resource "azurerm_managed_disk" "this" {
  name                 = var.name
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = var.sku
  create_option        = "Empty"
  disk_size_gb         = var.size_gb
  tags                 = var.tags
}

# Anexo opcional a uma VM existente. A VM precisa estar na mesma região do disco.
resource "azurerm_virtual_machine_data_disk_attachment" "this" {
  count = var.attach_to_vm_id != "" ? 1 : 0

  managed_disk_id    = azurerm_managed_disk.this.id
  virtual_machine_id = var.attach_to_vm_id
  lun                = var.lun
  caching            = var.caching
}
