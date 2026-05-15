# Kapro Example: Flux Pull Mode

This example shows the recommended pull-mode integration:

```mermaid
flowchart LR
  Release[Kapro Release] --> Hub[Kapro hub]
  Hub --> Version[Selected OCI bundle version]
  Version --> Spoke[MemberCluster]
  Spoke --> Flux[Flux OCIRepository + Kustomization]
  Flux --> Workload[Workloads]
```

In pull mode, spoke clusters run their own Flux controllers and pull the bundle
selected by Kapro.

## Apply

```bash
kubectl apply -f clusters/
kubectl apply -f bundles/
kubectl apply -f pipelines/
kubectl apply -f releases/
```

## Flux Objects

The `flux/` directory shows the spoke-side objects Kapro expects Flux to manage.
They are examples, not a replacement for installing Flux.

