variable "notification_handle" {
  description = "Where generated signals are routed, for example a Slack channel handle"
  type        = string
  default     = "@security-signals"
}
