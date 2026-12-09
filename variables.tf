variable "security_center_assessment_policies" {
  description = <<EOT
Map of security_center_assessment_policies, attributes below
Required:
    - description
    - display_name
Optional:
    - categories
    - implementation_effort
    - remediation_description
    - severity
    - threats
    - user_impact
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    description             = string
    display_name            = string
    categories              = optional(set(string))
    implementation_effort   = optional(string)
    remediation_description = optional(string)
    severity                = optional(string)
    threats                 = optional(set(string))
    user_impact             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        length(v.description) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.severity == null || (contains(["High", "Low", "Medium"], v.severity))
      )
    ])
    error_message = "must be one of: High, Low, Medium"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.categories == null || (alltrue([for x in v.categories : contains(["Unknown", "Compute", "Data", "IdentityAndAccess", "IoT", "Networking"], x)]))
      )
    ])
    error_message = "must be one of: Unknown, Compute, Data, IdentityAndAccess, IoT, Networking"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.implementation_effort == null || (contains(["High", "Low", "Moderate"], v.implementation_effort))
      )
    ])
    error_message = "must be one of: High, Low, Moderate"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.remediation_description == null || (length(v.remediation_description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.threats == null || (alltrue([for x in v.threats : contains(["AccountBreach", "DataExfiltration", "DataSpillage", "MaliciousInsider", "ElevationOfPrivilege", "ThreatResistance", "MissingCoverage", "DenialOfService"], x)]))
      )
    ])
    error_message = "must be one of: AccountBreach, DataExfiltration, DataSpillage, MaliciousInsider, ElevationOfPrivilege, ThreatResistance, MissingCoverage, DenialOfService"
  }
  validation {
    condition = alltrue([
      for k, v in var.security_center_assessment_policies : (
        v.user_impact == null || (contains(["High", "Low", "Moderate"], v.user_impact))
      )
    ])
    error_message = "must be one of: High, Low, Moderate"
  }
}

