# Grafana Cloud PDC

Create the PDC connection manually in Grafana Cloud, then copy these values into `stack/.env`:

- `GCLOUD_PDC_SIGNING_TOKEN`
- `GCLOUD_PDC_CLUSTER`
- `GCLOUD_HOSTED_GRAFANA_ID`

The PDC agent makes an outbound connection from your NAS to Grafana Cloud.
Do not expose InfluxDB publicly just for Grafana Cloud.
