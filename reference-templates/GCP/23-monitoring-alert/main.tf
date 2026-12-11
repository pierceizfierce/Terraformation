# Existing monitored instance and authorized channel required. Delta bytes counter aligned to bytes/sec; threshold illustrative. No assumption that high traffic equals packet loss or outage; configure missing-data alerts and tune baseline.
resource "google_monitoring_alert_policy" "example" {
  count        = var.enable_lab ? 1 : 0
  display_name = var.name
  combiner     = "OR"
  conditions {
    display_name = "Sustained receive traffic above 10 MB/s"
    condition_threshold {
      filter          = "metric.type=\"compute.googleapis.com/instance/network/received_bytes_count\" AND resource.type=\"gce_instance\" AND resource.labels.instance_id=\"${var.instance_id}\""
      comparison      = "COMPARISON_GT"
      threshold_value = 10000000
      duration        = "300s"
      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_RATE"
      }
      trigger { count = 1 }
    }
  }
  notification_channels = [var.notification_channel]
  documentation {
    content   = "Check traffic baseline, VM health and network dependencies; high throughput alone is not a fault."
    mime_type = "text/markdown"
  }
  user_labels = { managed_by = "terraform", environment = "lab" }
}
