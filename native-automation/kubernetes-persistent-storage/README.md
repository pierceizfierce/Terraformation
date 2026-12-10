# Kubernetes Persistent Storage


   Creates a 10 GiB default ReadWriteOnce Filesystem PVC in an explicit
namespace using an existing reviewed CSI StorageClass; lab capacity bounded
to 1–100 GiB. Wait for binding is disabled to support WaitForFirstConsumer;
a Pending claim can be legitimate before a Pod uses it. Terraform lifecycle
prevent_destroy protects against planned deletion while this resource remains
in configuration, not manual deletion or removal from configuration/state.
Storage may be billable and contain durable data. Review CSI driver,
availability zone/topology, access modes, underlying encryption, reclaim
policy, backup, expansion capability and application retention.
No Pod or storage controller is created. Do not shrink claims or remove
protective lifecycle without approved backup and data-loss analysis.

   ## Validate offline
   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```
   Provider-backed schema validation and mocked plan tests use no cloud credentials.
   The sample variable file contains fictional targets, and Kubernetes mock context
   points to an unreachable documentation address without credentials. Do not
   use it for a live plan. Prepare a private variable file with real authorized
   targets, review Terraform plan, state configuration and change control.
   A real plan can access remote APIs; only explicit operator-approved apply may
   change infrastructure. No live deployment was tested.
