# Recovery guide

## If the NAS dies

1. Rebuild the NAS or move the stack to another Docker host.
2. Restore `stack/` files and secret files.
3. Restore `influxdb3/data/` from backup.
4. Start the stack.
5. Verify InfluxDB UI and Grafana Cloud PDC health.

## If home internet is down

- AWS IoT Core still accepts publishes.
- Ingest into InfluxDB pauses.
- Grafana Cloud dashboards against InfluxDB are unavailable until connectivity returns.

## If an MQTT cert is compromised

1. Detach or revoke the affected certificate in AWS IoT Core.
2. Issue a replacement.
3. Update the affected client.
4. Verify policy attachments and reconnect.

## If the Influx token is lost

- Restore it from backup if possible.
- Otherwise create a new admin token and rotate the stack config.
- Update UI config, Telegraf output token, and Grafana Cloud datasource token.

## If PDC stops working

1. Confirm outbound connectivity from the NAS.
2. Confirm the PDC values in `.env`.
3. Restart `pdc-agent`.
4. Re-check the Grafana Cloud PDC status.
