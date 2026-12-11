# Existing approved capture target and restrictive mirror filter required. Truncation does not guarantee absence of sensitive payload. Review access, legal/privacy authorization, retention, VXLAN MTU and capture cost. No traffic captured by mock tests.
resource "aws_ec2_traffic_mirror_session" "example" {
  count                    = var.enable_lab ? 1 : 0
  description              = var.name
  network_interface_id     = var.source_eni
  traffic_mirror_target_id = var.mirror_target_id
  traffic_mirror_filter_id = var.mirror_filter_id
  session_number           = 1
  packet_length            = 128
  tags                     = var.tags
}
