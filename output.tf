output "id" {
  description = "an identifier for the resource with format"
  value       = google_kms_key_ring.gcp_kms_keyring.id
}
# ── Added by mPaaS dependent-resource PoC (additive, backward-compatible) ──
# Crypto keys are created with for_each keyed by key name → MAP shape.
# Consumers reference: module.kms.crypto_key_ids["<key-name>"]
output "crypto_key_ids" {
  description = "Map of crypto-key name → fully-qualified key id"
  value       = { for k, v in google_kms_crypto_key.gcp_kms_crypto_key : k => v.id }
}

output "keyring_id" {
  description = "Fully-qualified keyring id (alias of id, explicit name)"
  value       = google_kms_key_ring.gcp_kms_keyring.id
}
