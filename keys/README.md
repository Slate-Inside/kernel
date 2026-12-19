# SlateOS signing certificates

Public certificates only (RSA 4096, valid 2026-12-19 to 2036-12-19). The private keys are in private-keys/ next to the repositories and must never be committed.

| File | Certificate | Signs | SHA-256 fingerprint |
|---|---|---|---|
| `slate-boot.der` / `.pem` | SlateOS Secure Boot Signing 2026 | the Slate kernel (enrolled once as a MOK) | `2B:7E:19:90:D3:1A:C6:08:56:B9:3C:5F:09:1F:F0:24:6D:4C:99:2F:FC:7F:05:3C:12:FF:AB:83:18:C0:DF:9E` |
| `slate-mok.der` / `.pem` | SlateOS Kernel Module Signing 2026 | every kernel module, NVIDIA's included (built into the kernel) | `49:83:5E:24:05:E9:14:05:28:95:43:D5:EF:9A:95:8A:8C:53:21:D8:D1:02:37:94:8C:67:B1:6D:78:D2:E6:CA` |

Check a file: `openssl x509 -inform DER -in slate-boot.der -noout -fingerprint -sha256`

Also published at https://dl.slateos.invalid/keys/
