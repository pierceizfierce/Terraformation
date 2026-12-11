# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# account_id: "string" â€” required. The account id that is used to generate the service account email address and a stable unique id. It is unique within a project, must be 6-30 characters long, and match the regular expression [a-z]([-a-z0-9]*[a-z0-9]) to comply with RFC1035. Changing this forces a new service account to be created.
# create_ignore_already_exists: "bool" â€” optional. If set to true, skip service account creation if a service account with the same email already exists.
# description: "string" â€” optional. A text description of the service account. Must be less than or equal to 256 UTF-8 bytes.
# disabled: "bool" â€” optional. Whether the service account is disabled. Defaults to false
# display_name: "string" â€” optional. The display name for the service account. Can be updated without creating a new resource.
# email: "string" â€” computed-only. The e-mail address of the service account. This value should be referenced from any google_iam_policy data sources that would grant the service account privileges.
# id: "string" â€” optional, computed/defaultable.
# member: "string" â€” computed-only. The Identity of the service account in the form 'serviceAccount:{email}'. This value is often used to refer to the service account in order to grant IAM permissions.
# name: "string" â€” computed-only. The fully-qualified name of the service account.
# project: "string" â€” optional, computed/defaultable. The ID of the project that the service account will be created in. Defaults to the provider project configuration.
# unique_id: "string" â€” computed-only. The unique id of the service account.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
