# google_artifact_registry_repository: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `cleanup_policy_dry_run` | `"bool"` | optional | If true, the cleanup pipeline is prevented from deleting versions in this repository. |
| `create_time` | `"string"` | computed-only | The time when the repository was created. |
| `description` | `"string"` | optional | The user-provided description of the repository. |
| `effective_labels` | `["map","string"]` | computed-only | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `format` | `"string"` | required | The format of packages that are stored in the repository. Supported formats can be found [here](https://cloud.google.com/artifact-registry/docs/supported-formats). You can only create alpha formats if you are a member of the [alpha user group](https://cloud.google.com/artifact-registry/docs/supported-formats#alpha-access). |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `kms_key_name` | `"string"` | optional | The Cloud KMS resource name of the customer managed encryption key that’s used to encrypt the contents of the Repository. Has the form: 'projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key'. This value may not be changed after the Repository has been created. |
| `labels` | `["map","string"]` | optional | Labels with user-defined metadata. This field may contain up to 64 entries. Label keys and values may be no longer than 63 characters. Label keys must begin with a lowercase letter and may only contain lowercase letters, numeric characters, underscores, and dashes. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource. |
| `location` | `"string"` | optional, computed/defaultable | The name of the repository's location. In addition to specific regions, special values for multi-region locations are 'asia', 'europe', and 'us'. See [here](https://cloud.google.com/artifact-registry/docs/repositories/repo-locations), or use the [google_artifact_registry_locations](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/artifact_registry_locations) data source for possible values. |
| `mode` | `"string"` | optional | The mode configures the repository to serve artifacts from different sources. Default value: "STANDARD_REPOSITORY" Possible values: ["STANDARD_REPOSITORY", "VIRTUAL_REPOSITORY", "REMOTE_REPOSITORY"] |
| `name` | `"string"` | computed-only | The name of the repository, for example: "repo1" |
| `project` | `"string"` | optional, computed/defaultable | See provider docs |
| `registry_uri` | `"string"` | computed-only | The repository endpoint, for example: us-docker.pkg.dev/my-proj/my-repo. |
| `repository_id` | `"string"` | required | The last part of the repository name, for example: "repo1" |
| `terraform_labels` | `["map","string"]` | computed-only | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `update_time` | `"string"` | computed-only | The time when the repository was last updated. |
| `cleanup_policies` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `cleanup_policies.action` | `"string"` | optional | Policy action. Possible values: ["DELETE", "KEEP"] |
| `cleanup_policies.id` | `"string"` | required | See provider docs |
| `cleanup_policies.condition` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cleanup_policies.condition.newer_than` | `"string"` | optional | Match versions newer than a duration. |
| `cleanup_policies.condition.older_than` | `"string"` | optional | Match versions older than a duration. |
| `cleanup_policies.condition.package_name_prefixes` | `["list","string"]` | optional | Match versions by package prefix. Applied on any prefix match. |
| `cleanup_policies.condition.tag_prefixes` | `["list","string"]` | optional | Match versions by tag prefix. Applied on any prefix match. |
| `cleanup_policies.condition.tag_state` | `"string"` | optional | Match versions by tag status. Default value: "ANY" Possible values: ["TAGGED", "UNTAGGED", "ANY"] |
| `cleanup_policies.condition.version_name_prefixes` | `["list","string"]` | optional | Match versions by version name prefix. Applied on any prefix match. |
| `cleanup_policies.most_recent_versions` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cleanup_policies.most_recent_versions.keep_count` | `"number"` | optional | Minimum number of versions to keep. |
| `cleanup_policies.most_recent_versions.package_name_prefixes` | `["list","string"]` | optional | Match versions by package prefix. Applied on any prefix match. |
| `docker_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `docker_config.immutable_tags` | `"bool"` | optional | The repository which enabled this flag prevents all tags from being modified, moved or deleted. This does not prevent tags from being created. |
| `maven_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maven_config.allow_snapshot_overwrites` | `"bool"` | optional | The repository with this flag will allow publishing the same snapshot versions. |
| `maven_config.version_policy` | `"string"` | optional | Version policy defines the versions that the registry will accept. Default value: "VERSION_POLICY_UNSPECIFIED" Possible values: ["VERSION_POLICY_UNSPECIFIED", "RELEASE", "SNAPSHOT"] |
| `remote_repository_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.description` | `"string"` | optional | The description of the remote source. |
| `remote_repository_config.disable_upstream_validation` | `"bool"` | optional | If true, the remote repository upstream and upstream credentials will not be validated. |
| `remote_repository_config.apt_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.apt_repository.public_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.apt_repository.public_repository.repository_base` | `"string"` | required | A common public repository base for Apt, e.g. '"debian/dists/stable"' Possible values: ["DEBIAN", "UBUNTU", "DEBIAN_SNAPSHOT"] |
| `remote_repository_config.apt_repository.public_repository.repository_path` | `"string"` | required | Specific repository from the base. |
| `remote_repository_config.common_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.common_repository.uri` | `"string"` | required | One of: a. Artifact Registry Repository resource, e.g. 'projects/UPSTREAM_PROJECT_ID/locations/REGION/repositories/UPSTREAM_REPOSITORY' b. URI to the registry, e.g. '"https://registry-1.docker.io"' c. URI to Artifact Registry Repository, e.g. '"https://REGION-docker.pkg.dev/UPSTREAM_PROJECT_ID/UPSTREAM_REPOSITORY"' |
| `remote_repository_config.docker_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.docker_repository.public_repository` | `"string"` | optional | Address of the remote repository. Possible values: ["DOCKER_HUB"] |
| `remote_repository_config.docker_repository.custom_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.docker_repository.custom_repository.uri` | `"string"` | optional | Specific uri to the registry, e.g. '"https://registry-1.docker.io"' |
| `remote_repository_config.maven_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.maven_repository.public_repository` | `"string"` | optional | Address of the remote repository. Possible values: ["MAVEN_CENTRAL"] |
| `remote_repository_config.maven_repository.custom_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.maven_repository.custom_repository.uri` | `"string"` | optional | Specific uri to the registry, e.g. '"https://repo.maven.apache.org/maven2"' |
| `remote_repository_config.npm_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.npm_repository.public_repository` | `"string"` | optional | Address of the remote repository. Possible values: ["NPMJS"] |
| `remote_repository_config.npm_repository.custom_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.npm_repository.custom_repository.uri` | `"string"` | optional | Specific uri to the registry, e.g. '"https://registry.npmjs.org"' |
| `remote_repository_config.python_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.python_repository.public_repository` | `"string"` | optional | Address of the remote repository. Possible values: ["PYPI"] |
| `remote_repository_config.python_repository.custom_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.python_repository.custom_repository.uri` | `"string"` | optional | Specific uri to the registry, e.g. '"https://pypi.io"' |
| `remote_repository_config.upstream_credentials` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.upstream_credentials.username_password_credentials` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.upstream_credentials.username_password_credentials.password_secret_version` | `"string"` | optional | The Secret Manager key version that holds the password to access the remote repository. Must be in the format of 'projects/{project}/secrets/{secret}/versions/{version}'. |
| `remote_repository_config.upstream_credentials.username_password_credentials.username` | `"string"` | optional | The username to access the remote repository. |
| `remote_repository_config.yum_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.yum_repository.public_repository` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_repository_config.yum_repository.public_repository.repository_base` | `"string"` | required | A common public repository base for Yum. Possible values: ["CENTOS", "CENTOS_DEBUG", "CENTOS_VAULT", "CENTOS_STREAM", "ROCKY", "EPEL"] |
| `remote_repository_config.yum_repository.public_repository.repository_path` | `"string"` | required | Specific repository from the base, e.g. '"pub/rocky/9/BaseOS/x86_64/os"' |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `virtual_repository_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `virtual_repository_config.upstream_policies` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `virtual_repository_config.upstream_policies.id` | `"string"` | optional | The user-provided ID of the upstream policy. |
| `virtual_repository_config.upstream_policies.priority` | `"number"` | optional | Entries with a greater priority value take precedence in the pull order. |
| `virtual_repository_config.upstream_policies.repository` | `"string"` | optional | A reference to the repository resource, for example: "projects/p1/locations/us-central1/repository/repo1". |
| `vulnerability_scanning_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vulnerability_scanning_config.enablement_config` | `"string"` | optional | This configures whether vulnerability scanning is automatically performed for artifacts pushed to this repository. Possible values: ["INHERITED", "DISABLED"] |
| `vulnerability_scanning_config.enablement_state` | `"string"` | computed-only | This field returns whether scanning is active for this repository. |
| `vulnerability_scanning_config.enablement_state_reason` | `"string"` | computed-only | This provides an explanation for the state of scanning on this repository. |
