# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# default_event_based_hold: "bool" â€” optional. Whether or not to automatically apply an eventBasedHold to new objects added to the bucket.
# effective_labels: ["map","string"] â€” computed-only. All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
# enable_object_retention: "bool" â€” optional. Enables each object in the bucket to have its own retention policy, which prevents deletion until stored for a specific length of time.
# force_destroy: "bool" â€” optional. When deleting a bucket, this boolean option will delete all contained objects, or anywhereCaches (if any). If you try to delete a bucket that contains objects or anywhereCaches, Terraform will fail that run, deleting anywhereCaches may take 80 minutes to complete.
# id: "string" â€” optional, computed/defaultable.
# labels: ["map","string"] â€” optional. A set of key/value label pairs to assign to the bucket.
# location: "string" â€” required. The Google Cloud Storage location or region.
# name: "string" â€” required. The name of the bucket.
# project: "string" â€” optional, computed/defaultable. The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
# project_number: "number" â€” computed-only. The project number of the project in which the resource belongs.
# public_access_prevention: "string" â€” optional, computed/defaultable. Prevents public access to a bucket.
# requester_pays: "bool" â€” optional. Enables Requester Pays on a storage bucket.
# rpo: "string" â€” optional, computed/defaultable. Specifies the RPO setting of bucket. If set 'ASYNC_TURBO', The Turbo Replication will be enabled for the dual-region bucket. Value 'DEFAULT' will set RPO setting to default. Turbo Replication is only for buckets in dual-regions.See the docs for more details.
# self_link: "string" â€” computed-only. The URI of the created resource.
# storage_class: "string" â€” optional. The Storage Class of the new bucket. Supported values include: STANDARD, MULTI_REGIONAL, REGIONAL, NEARLINE, COLDLINE, ARCHIVE.
# terraform_labels: ["map","string"] â€” computed-only. The combination of labels configured directly on the resource and default labels configured on the provider.
# time_created: "string" â€” computed-only. The creation time of the bucket in RFC 3339 format.
# uniform_bucket_level_access: "bool" â€” optional, computed/defaultable. Enables uniform bucket-level access on a bucket.
# updated: "string" â€” computed-only. The time at which the bucket's metadata or IAM policy was last updated, in RFC 3339 format.
# url: "string" â€” computed-only. The base URL of the bucket, in the format gs://<bucket-name>.
# autoclass { ... } â€” nested block (list; min=0; max=1)
# autoclass.enabled: "bool" â€” required. While set to true, autoclass automatically transitions objects in your bucket to appropriate storage classes based on each object's access pattern.
# autoclass.terminal_storage_class: "string" â€” optional, computed/defaultable. The storage class that objects in the bucket eventually transition to if they are not read for a certain length of time. Supported values include: NEARLINE, ARCHIVE.
# cors { ... } â€” nested block (list; min=0; max=unspecified)
# cors.max_age_seconds: "number" â€” optional. The value, in seconds, to return in the Access-Control-Max-Age header used in preflight responses.
# cors.method: ["list","string"] â€” optional. The list of HTTP methods on which to include CORS response headers, (GET, OPTIONS, POST, etc) Note: "*" is permitted in the list of methods, and means "any method".
# cors.origin: ["list","string"] â€” optional. The list of Origins eligible to receive CORS response headers. Note: "*" is permitted in the list of origins, and means "any Origin".
# cors.response_header: ["list","string"] â€” optional. The list of HTTP headers other than the simple response headers to give permission for the user-agent to share across domains.
# custom_placement_config { ... } â€” nested block (list; min=0; max=1)
# custom_placement_config.data_locations: ["set","string"] â€” required. The list of individual regions that comprise a dual-region bucket. See the docs for a list of acceptable regions. Note: If any of the data_locations changes, it will recreate the bucket.
# encryption { ... } â€” nested block (list; min=0; max=1)
# encryption.default_kms_key_name: "string" â€” required. A Cloud KMS key that will be used to encrypt objects inserted into this bucket, if no encryption method is specified. You must pay attention to whether the crypto key is available in the location that this bucket is created in. See the docs for more details.
# hierarchical_namespace { ... } â€” nested block (list; min=0; max=1)
# hierarchical_namespace.enabled: "bool" â€” required. Set this field true to organize bucket with logical file system structure.
# ip_filter { ... } â€” nested block (list; min=0; max=1)
# ip_filter.allow_all_service_agent_access: "bool" â€” optional. Whether to allow all service agents to access the bucket regardless of the IP filter configuration.
# ip_filter.allow_cross_org_vpcs: "bool" â€” optional. Whether to allow cross-org VPCs in the bucket's IP filter configuration.
# ip_filter.mode: "string" â€” required. The mode of the IP filter. Valid values are 'Enabled' and 'Disabled'.
# ip_filter.public_network_source { ... } â€” nested block (list; min=0; max=1)
# ip_filter.public_network_source.allowed_ip_cidr_ranges: ["list","string"] â€” required. The list of public IPv4, IPv6 cidr ranges that are allowed to access the bucket.
# ip_filter.vpc_network_sources { ... } â€” nested block (list; min=0; max=unspecified)
# ip_filter.vpc_network_sources.allowed_ip_cidr_ranges: ["list","string"] â€” required. The list of public or private IPv4 and IPv6 CIDR ranges that can access the bucket.
# ip_filter.vpc_network_sources.network: "string" â€” required. Name of the network. Format: projects/{PROJECT_ID}/global/networks/{NETWORK_NAME}
# lifecycle_rule { ... } â€” nested block (list; min=0; max=100)
# lifecycle_rule.action { ... } â€” nested block (set; min=1; max=1)
# lifecycle_rule.action.storage_class: "string" â€” optional. The target Storage Class of objects affected by this Lifecycle Rule. Supported values include: MULTI_REGIONAL, REGIONAL, NEARLINE, COLDLINE, ARCHIVE.
# lifecycle_rule.action.type: "string" â€” required. The type of the action of this Lifecycle Rule. Supported values include: Delete, SetStorageClass and AbortIncompleteMultipartUpload.
# lifecycle_rule.condition { ... } â€” nested block (set; min=1; max=1)
# lifecycle_rule.condition.age: "number" â€” optional. Minimum age of an object in days to satisfy this condition.
# lifecycle_rule.condition.created_before: "string" â€” optional. Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
# lifecycle_rule.condition.custom_time_before: "string" â€” optional. Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
# lifecycle_rule.condition.days_since_custom_time: "number" â€” optional. Number of days elapsed since the user-specified timestamp set on an object.
# lifecycle_rule.condition.days_since_noncurrent_time: "number" â€” optional. Number of days elapsed since the noncurrent timestamp of an object. This condition is relevant only for versioned objects.
# lifecycle_rule.condition.matches_prefix: ["list","string"] â€” optional. One or more matching name prefixes to satisfy this condition.
# lifecycle_rule.condition.matches_storage_class: ["list","string"] â€” optional. Storage Class of objects to satisfy this condition. Supported values include: MULTI_REGIONAL, REGIONAL, NEARLINE, COLDLINE, ARCHIVE, STANDARD, DURABLE_REDUCED_AVAILABILITY.
# lifecycle_rule.condition.matches_suffix: ["list","string"] â€” optional. One or more matching name suffixes to satisfy this condition.
# lifecycle_rule.condition.noncurrent_time_before: "string" â€” optional. Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
# lifecycle_rule.condition.num_newer_versions: "number" â€” optional. Relevant only for versioned objects. The number of newer versions of an object to satisfy this condition.
# lifecycle_rule.condition.send_age_if_zero: "bool" â€” optional. While set true, age value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the age field. It can be used alone or together with age.
# lifecycle_rule.condition.send_days_since_custom_time_if_zero: "bool" â€” optional. While set true, days_since_custom_time value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the days_since_custom_time field. It can be used alone or together with days_since_custom_time.
# lifecycle_rule.condition.send_days_since_noncurrent_time_if_zero: "bool" â€” optional. While set true, days_since_noncurrent_time value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the days_since_noncurrent_time field. It can be used alone or together with days_since_noncurrent_time.
# lifecycle_rule.condition.send_num_newer_versions_if_zero: "bool" â€” optional. While set true, num_newer_versions value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the num_newer_versions field. It can be used alone or together with num_newer_versions.
# lifecycle_rule.condition.with_state: "string" â€” optional, computed/defaultable. Match to live and/or archived objects. Unversioned buckets have only live objects. Supported values include: "LIVE", "ARCHIVED", "ANY".
# logging { ... } â€” nested block (list; min=0; max=1)
# logging.log_bucket: "string" â€” required. The bucket that will receive log objects.
# logging.log_object_prefix: "string" â€” optional, computed/defaultable. The object prefix for log objects. If it's not provided, by default Google Cloud Storage sets this to this bucket's name.
# retention_policy { ... } â€” nested block (list; min=0; max=1)
# retention_policy.is_locked: "bool" â€” optional. If set to true, the bucket will be locked and permanently restrict edits to the bucket's retention policy. Caution: Locking a bucket is an irreversible action.
# retention_policy.retention_period: "string" â€” required. The period of time, in seconds, that objects in the bucket must be retained and cannot be deleted, overwritten, or archived. The value must be less than 3,155,760,000 seconds.
# soft_delete_policy { ... } â€” nested block (list; min=0; max=1)
# soft_delete_policy.effective_time: "string" â€” computed-only. Server-determined value that indicates the time from which the policy, or one with a greater retention, was effective. This value is in RFC 3339 format.
# soft_delete_policy.retention_duration_seconds: "number" â€” optional. The duration in seconds that soft-deleted objects in the bucket will be retained and cannot be permanently deleted. Default value is 604800.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# versioning { ... } â€” nested block (list; min=0; max=1)
# versioning.enabled: "bool" â€” required. While set to true, versioning is fully enabled for this bucket.
# website { ... } â€” nested block (list; min=0; max=1)
# website.main_page_suffix: "string" â€” optional. Behaves as the bucket's directory index where missing objects are treated as potential directories.
# website.not_found_page: "string" â€” optional. The custom object to return when a requested resource is not found.
