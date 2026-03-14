# Architecture guide

## Decision

Use this split:

- **Broker:** AWS IoT Core
- **Observability stack:** home NAS via Portainer
- **Dashboards:** Grafana Cloud

## Reference flow

```text
Internet game servers / producers
        |
        v
   AWS IoT Core
        |
        v
   Telegraf (home NAS)
        |
        v
  InfluxDB 3 Core (home NAS)
        |
        +--> InfluxDB 3 UI
        |
        +--> PDC agent ---> Grafana Cloud
```

## Trust boundaries

### Public internet
- Game servers and other publishers connect to AWS IoT Core.
- Keep TLS mandatory.
- Prefer mTLS for long-lived trusted clients.

### Home NAS
- Telegraf subscribes to AWS IoT Core.
- InfluxDB stays private.
- PDC creates an outbound connection to Grafana Cloud.

### Grafana Cloud
- End users access Grafana Cloud only.
- They do not reach your NAS directly.

## Failure modes

### Home NAS or home internet down
- Publishers still reach AWS IoT Core.
- Telegraf stops ingesting.
- Grafana Cloud cannot query historical data through PDC.
- Telemetry resumes when the NAS returns.

### AWS IoT Core issue
- Public MQTT ingestion is unavailable.
- This is why the broker should remain in AWS rather than at home.

## Why not host the broker at home

Not recommended for internet-facing game traffic because you would take on:
- public exposure of the broker
- patching and abuse handling
- TLS/auth hardening
- outage risk from a single home uplink and power source

## Evolution path

### V1
- AWS IoT Core standard endpoint
- mTLS clients
- TIPCS on NAS
- Grafana Cloud via PDC

### V2
- custom domain, for example `mq.example.com`
- optional custom authorizer for developer tooling
- fleet provisioning for scalable onboarding

### V3
- move TIPCS from NAS to EC2/ECS if uptime requirements grow
- leave the broker unchanged in AWS IoT Core
