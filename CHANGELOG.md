# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com),
and this project adheres to [Semantic Versioning](https://semver.org).

## [Unreleased]

### Added
- Initial project setup and repository creation (`delivery-kpi-dashboard`).
- Added `README.md` and `CHANGELOG.md`.

## [11.12.2026] – Data exploration (BigQuery)
- Loaded orders (99,441), customers (99,441) and reviews (99,224) into BigQuery
- 96,478 orders have status "delivered"; other statuses excluded from the analysis
- Delivered orders missing dates: 14 approval, 2 carrier handover, 8 customer delivery
- 551 orders have more than one review; reviews will be averaged per order before joining
