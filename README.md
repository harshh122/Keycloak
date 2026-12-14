cat <<'EOF' > README.md
# Keycloak 26.8.2 — Deployment & CI/CD Pipeline Guide

This repository contains the containerized **Keycloak 26.8.2** setup for `app-realm`, including the custom Liferay User Storage SPI, custom login theme, realm configuration, and production `Dockerfile`.

## 1. Repository Structure

| Path | Container Path | Description |
| :--- | :--- | :--- |
| `./providers/` | `/opt/keycloak/providers` | Custom Liferay SPI (`liferay-user-storage-1.0.0.jar`) |
| `./themes/` | `/opt/keycloak/themes` | Custom login theme (`govcon360-login-theme`) |
| `./realm-config/` | — | Exported realm configuration (`app-realm`) |
| `./Dockerfile` | — | Production-optimized build (`start --optimized`) |
| `./docker-compose.yml` | — | Local development compose file |
| `./.env.example` | — | Sample environment variables template |

## 2. Environment Variables & CI/CD Secrets

Store credentials as CI/CD secrets—do **not** commit `.env` files.

* **Required Secrets / Per-Env:** `POSTGRES_HOST`, `POSTGRES_PORT` (`5432`), `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `KC_HOSTNAME` (e.g., `https://<env-domain>/keycloak`), `KC_BOOTSTRAP_ADMIN_USERNAME`, `KC_BOOTSTRAP_ADMIN_PASSWORD` *(fresh DB only)*.
* **Static Config:** `KC_DB=postgres`, `KC_DB_SCHEMA=keycloak`, `KC_HTTP_RELATIVE_PATH=/keycloak`, `KC_HTTP_ENABLED=true`, `KC_PROXY_HEADERS=xforwarded`, `KC_HEALTH_ENABLED=true`, `KC_SPI_USER_STORAGE_PROVIDER_TIMEOUT=15000`.

## 3. Ports & Healthchecks

* **App Traffic:** `8080`
* **Healthchecks:** `9000` (`/keycloak/health/ready` and `/keycloak/health/live`)

## 4. Reverse Proxy Requirements

Route `/keycloak` to port `8080` and forward `X-Forwarded-For`, `X-Forwarded-Proto`, and `X-Forwarded-Host`.

## 5. Run Locally

```bash
cp .env.example .env
docker compose up -d
