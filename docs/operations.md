# Operations guide

## Daily operations

- Check Portainer for container health.
- Check Telegraf logs for MQTT reconnects or parse errors.
- Check InfluxDB free disk space on the NAS.
- Check Grafana Cloud datasource health through the PDC connection.

## NAS services in the stack

- `influxdb3-core`
- `influxdb3-ui`
- `telegraf`
- `pdc-agent`
- `influxdb3-init` (one-shot init job)

## Configuration files

- `stack/compose.yml`
- `stack/.env`
- `stack/telegraf/telegraf.conf`
- `stack/influxdb3-ui/config/config.json`
- `stack/influxdb3/admin-token.json`

## Secrets

Do not commit real secrets.

Keep these local only:
- InfluxDB admin token
- Grafana Cloud PDC values
- MQTT client key/cert files
- any custom authorizer secrets

## Backups

Back up at least:
- `stack/influxdb3/data/`
- `stack/influxdb3/admin-token.json`
- `stack/.env`
- `stack/influxdb3-ui/config/config.json`
- Telegraf config and MQTT certs

## Upgrades

### AWS IaC
- review plan output
- apply in a controlled window
- keep policy changes narrow

### NAS stack
- pull new images in Portainer or with Compose
- update one service at a time if you want low risk
- confirm InfluxDB and PDC health after each update

## Grafana Cloud

Keep Grafana Cloud configuration manual unless you later decide to automate it.
For the initial version, manual is simpler and safer.
