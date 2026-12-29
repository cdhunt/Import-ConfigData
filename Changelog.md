# Changelog

## v0.2.1

- Fix: TOML files return every top-level value, not only the first value or the last table
- Fix: TOML tables, nested tables and nested arrays keep their structure
- Fix: JSON values keep their structure in Windows PowerShell 5.1

## v0.2

- Adds `json` support

## v0.1

- [6c12e8d](https://github.com/cdhunt/potel/commit/6c12e8d6dcce2c44b1c70232268217794dd89696) Adds test for [httpunitPS](https://github.com/cdhunt/httpunitPS) configs and fixes related issues
- [5d7ab92](https://github.com/cdhunt/potel/commit/5d7ab9264c52e8c02a13fd14aa37873000be9e26) Tests for PowerShell 5.1
- Basic support for psd1, toml, and yaml.
