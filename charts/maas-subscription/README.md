# maas-subscription

Creates a `MaaSSubscription` in OpenShift AI Models-as-a-Service (MaaS) for one AI501 participant.

A subscription is the *quota* side of MaaS governance: which models a user may call and how many tokens
per minute. The platform team publishes the models (`MaaSModelRef`) and grants access (`MaaSAuthPolicy`);
the user only sees the models and can only create API keys once a subscription names them as owner.

| Value | Description | Default |
|---|---|---|
| `USER_NAME` | Your OpenShift user (required). Name prefix and owner of the subscription | `""` |
| `maasNamespace` | MaaS tenant namespace | `models-as-a-service` |
| `subscription.name` | Name suffix: `<USER_NAME>-<name>` | `canopy` |
| `subscription.priority` | Highest priority wins when a user has several subscriptions | `10` |
| `models[]` | `name`, `namespace` and `tokensPerMinute` of each published model | `llama32`, `llama32-fp8` in `ai501`, 20000 tokens/min |

Example (GitOps `config.yaml`):

```yaml
chart_path: charts/maas-subscription
USER_NAME: user1
```
