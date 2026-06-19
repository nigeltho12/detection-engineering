# Detection as code: high or critical cloud-posture issue on an internet-exposed resource.
# Generalized template. Validate attribute paths against your own ingested log schema
# in Log Explorer before relying on this rule.
resource "datadog_security_monitoring_rule" "critical_issue_exposed_resource" {
  name    = "High or Critical Issue on Internet-Exposed Resource"
  enabled = true

  message = <<-EOT
    {{@resource.name}} has a {{@severity}} issue ({{@issue.type}}) on an exposed resource.
    Confirm exposure and review access logs for this resource.
    Notify: ${var.notification_handle}
  EOT

  query {
    name            = "issue"
    query           = "source:(cloud_posture) @evt.category:issue @severity:(high OR critical) @resource.exposure:(public OR internet_facing) @status:open"
    aggregation     = "count"
    group_by_fields = ["@resource.name", "@issue.type"]
  }

  case {
    name      = "critical"
    status    = "critical"
    condition = "issue > 0"
  }

  options {
    evaluation_window   = 300
    keep_alive          = 3600
    max_signal_duration = 86400
  }

  tags = ["team:security", "source:cloud_posture", "managed_by:terraform"]
}
