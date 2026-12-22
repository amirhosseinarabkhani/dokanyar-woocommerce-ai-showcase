# DokanYar — Multi-Store Telegram-to-WooCommerce & Torob AI SaaS

**Live Bot:** [@Dokanyarman_bot](https://t.me/Dokanyarman_bot) · **Platform:** [dokanyarman.ir](https://dokanyarman.ir)

DokanYar is a multi-tenant Telegram AI automation platform designed for Persian e-commerce stores running on **WooCommerce** and indexed by **Torob**. Store owners forward product photos, voice notes, text specs, or supplier price-list images directly in Telegram, and DokanYar publishes SEO-optimized, WebP-compressed products and bulk price/stock updates automatically.

> **Repository Scope:** This is the public engineering showcase containing the system architecture, multi-store SQLite schema, Docker deployment templates, and `n8n` reverse-alert workflows. Proprietary bot business logic and store credentials are kept private.

---

## System Architecture

```mermaid
flowchart LR
    U["Store Owner (Telegram)"] -->|"Photo Album / Voice / Text / Supplier Price List"| B["DokanYar Bot (Python Asyncio)"]
    B -->|"Text & SEO JSON"| Q["Inferway API (Qwen4-35B)"]
    B -->|"Voice / Image OCR / Fallback"| G["Google Gemini API"]
    B -->|"Multi-Store State & Drafts"| DB[("SQLite (schema.sql)")]
    B -->|"WebP Media + REST & Batch API"| WC["WooCommerce Store"]
    WC -->|"Auto-Crawl Feed"| T["Torob Marketplace"]
    WC -->|"Low-Stock / New Order Webhooks"| N["n8n Workflow"]
    N -->|"Instant Alert"| U
```

---

## Core Engineering Highlights

- **Multi-Photo Album & WebP Media Pipeline:** Debounces Telegram `media_group_id` albums, compresses images to WebP via Pillow, uploads galleries to WordPress Media REST API, and attaches featured + gallery images automatically.
- **Torob Guard Compliance:** Validates regular/sale pricing, stock status, SKU formatting, and required fields prior to publishing so Torob crawlers index clean, accurate listings without wasted ad clicks.
- **Dual-Provider LLM Routing:** Routes structured Persian text/SEO extraction to **Inferway (`Qwen4-35B`)** for high-throughput low-latency generation, while reserving **Gemini** for multimodal voice transcription, supplier price-list OCR, and automatic failover.
- **OCR Supplier Price-List Sync:** Parses photographed/forwarded wholesale price sheets, applies store-configured profit margins (`default_margin_pct`), previews matched SKUs/products, and updates prices in bulk.
- **Voice-Driven Bulk Updates (WooCommerce Batch API):** Supports conversational Persian commands (e.g., *"increase all coffee prices by 15%"*) executed atomically through the WooCommerce Batch endpoint.
- **Interactive Catalog Browser & Single-Product Editor:** Category-filtered in-bot product browser allowing quick price, stock, or title edits via buttons or voice notes.
- **Reverse Webhooks (`n8n`):** Real-time Telegram alerts when WooCommerce inventory drops below threshold (`<= 3` or `outofstock`) or a new order is placed ([woo-reverse-alerts.json](n8n-workflows/woo-reverse-alerts.json)).

---

## Repository Structure

```text
dokanyar-woocommerce-ai-showcase/
├── README.md
├── schema.sql                         # Multi-store SQLite schema (stores, pending_drafts, activity_log)
├── Dockerfile.example                 # Python 3.12-slim bot container image
├── docker-compose.example.yml         # Local WordPress + WooCommerce + MariaDB + Bot stack
├── .env.example                       # Environment variable template (no secrets)
└── n8n-workflows/
    └── woo-reverse-alerts.json        # WooCommerce -> n8n -> Telegram low-stock & order alerts
```

---

## Tech Stack

- **Backend & Bot:** Python 3.12, `python-telegram-bot` (Asyncio), FastAPI, Pydantic, Pillow (WebP)
- **AI / Multimodal:** Inferway (`Qwen4-35B`), Google Gemini API (Voice + Vision OCR), Structured JSON Output
- **Integrations & Automation:** WooCommerce REST & Batch APIs, WordPress Media API, `n8n` Webhooks
- **Data & DevOps:** SQLite, Docker, Docker Compose, Ubuntu Linux VPS, Nginx + SSL
