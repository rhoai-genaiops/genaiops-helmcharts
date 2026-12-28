# maas-model

Publishes a model through OpenShift AI Models-as-a-Service (MaaS): a KServe `LLMInferenceService` on vLLM
CPU (the RHOAI CPU preset), routed through the MaaS gateway, plus its `MaaSModelRef` and a `MaaSAuthPolicy` (who may call it: by default only you).

Used in AI501 chapter 12 to publish the fine-tuned Socratic tutor from the participant's toolings
namespace. The model ID in MaaS is `publishers/<release namespace>/models/<name>`. Callers need a
`MaaSSubscription` that includes the model, and an API key.

| Value | Description | Default |
|---|---|---|
| `USER_NAME` | Your OpenShift user (required) | `""` |
| `name` | Model name (LLMInferenceService, MaaSModelRef, served model name) | `socratic-model` |
| `uri` | Model location | `oci://image-registry.openshift-image-registry.svc:5000/<USER_NAME>-canopy/<name>:<version>` |
| `version` | Modelcar tag | `0.0.1` |
| `imageNamespace` | Namespace whose registry holds the modelcar (gets an image-puller RoleBinding) | `<USER_NAME>-canopy` |
| `allowedUsers` | Users who may call the model (MaaSAuthPolicy) | `[USER_NAME]` |
| `preset` | LLMInferenceServiceConfig for vLLM CPU | `v3-6-0-kserve-config-llm-template-cpu` |
| `args`, `env`, `resources` | vLLM arguments, environment and pod resources | 2048 context, 1 GiB KV cache, 2-4 CPU, 6-8Gi |

The release namespace must carry `maas.opendatahub.io/gateway-access=true` (the AI501 platform labels
`<user>-toolings`). Callers still need a `MaaSSubscription` that includes the model.
