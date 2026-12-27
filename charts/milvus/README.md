# Milvus

A small, self-contained [Milvus](https://milvus.io) vector database for the Canopy RAG exercises, plus
[Attu](https://github.com/zilliztech/attu), Milvus' web UI.

It wraps the upstream [milvus-helm](https://github.com/zilliztech/milvus-helm) chart (`milvus` 4.2.52,
Milvus 2.5) with lab-friendly defaults:

- **Standalone** mode: a single Milvus pod, no cluster components
- **Embedded etcd** and **local storage**: no separate etcd, MinIO or Pulsar to run
- **Attu** enabled, with an OpenShift Route

## How the course uses it

| Environment | Release | Milvus address (in the cluster) | Deployed by |
|---|---|---|---|
| `<USER_NAME>-canopy` | `milvus` | `http://milvus.<USER_NAME>-canopy.svc.cluster.local:19530` | console: Helm > Create Helm Release |
| `<USER_NAME>-test` | `milvus-test` | `http://milvus-test.<USER_NAME>-test.svc.cluster.local:19530` | Argo CD (`canopy/test/milvus/config.yaml`) |
| `<USER_NAME>-prod` | `milvus-prod` | `http://milvus-prod.<USER_NAME>-prod.svc.cluster.local:19530` | Argo CD (`canopy/prod/milvus/config.yaml`) |

The Milvus Service takes the release name, so within the same namespace `http://<release>:19530` works too.

For GitOps, the config file only needs the chart path:

```yaml
chart_path: charts/milvus
```

## Connect

```python
from pymilvus import MilvusClient

client = MilvusClient(uri="http://milvus-test:19530")
print(client.list_collections())
```

Attu is published at `https://<release>-attu-<namespace>.<CLUSTER_DOMAIN>`. In Attu, use the Milvus address
above (for example `http://milvus-test.<USER_NAME>-test.svc.cluster.local:19530`) to connect.

## Values

Everything under `milvus:` is passed to the upstream chart, so any
[milvus-helm value](https://github.com/zilliztech/milvus-helm/blob/master/charts/milvus/values.yaml) can be
set there. The ones this chart changes:

| Value | Default here | Why |
|---|---|---|
| `milvus.cluster.enabled` | `false` | standalone mode |
| `milvus.etcd.enabled` | `false` | etcd runs embedded in the Milvus pod |
| `milvus.minio.enabled` | `false` | data stays on the Milvus pod's local storage |
| `milvus.pulsarv3.enabled` | `false` | not needed in standalone mode |
| `milvus.extraConfigFiles."user.yaml"` | embedded etcd + `storageType: local` | settings for the above |
| `milvus.attu.enabled` / `milvus.attu.route.enabled` | `true` / `true` | web UI with a Route |

Persistence and resources follow the upstream defaults.
