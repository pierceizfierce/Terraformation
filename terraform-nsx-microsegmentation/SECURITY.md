# Security

The default lab is isolated: no Tier-0 attachment or upstream route advertisements. All addresses and Policy paths are fictional. The provider enforces certificate verification and accepts a trusted CA file when required. No plaintext secrets, keys or tokens belong in source, variables, plans or state.

Use approved NSXT_USERNAME/NSXT_PASSWORD injection or registered client certificate authentication per provider documentation. Do not grant broad administrator access merely for convenience. NSX permissions and DFW licensing depend on the actual environment. Protect credentials, state and plan files at rest, in transit and in CI; sensitive values are not automatically excluded from Terraform state.

DFW rules are stateful, logged and scoped to newly created segment groups. Existing category ordering, policies, exclusion lists, membership realization and guest IP discovery can change effective behavior. Confirm before connecting workloads; default deny can otherwise interrupt management and service dependencies. Validate L2/IPv6 and additional controls separately. The optional Tier-0 connection can introduce routing into an existing domain and is high impact; review upstream policy and return routes before enabling it.

The mock provider tests do not negotiate TLS, exercise actual NSX API authorization, or prove dataplane enforcement. They cannot replace lab integration testing. No automated applies or writes are included in CI.

Report security issues privately to the repository maintainer and redact production details.
