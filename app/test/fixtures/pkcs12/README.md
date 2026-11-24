# Synthetic PKCS#12 fixtures

Synthetic TrustedQSL-style certificate backups for the `certificate` account
field's tests. The certificate has no ARRL authority, and the key in them is
public: use them only in offline tests. Their password is `ferry-fixture`.

`synthetic-current.p12` uses PBES2/AES with a SHA-256 MAC;
`synthetic-legacy.p12` uses the RC2/3DES encryption and SHA-1 MAC TQSL wrote
for years. `certificate.pem` is the certificate inside both. The signature in
`vector.json`, over its `canonical` text, was made independently with OpenSSL.

They are the fixtures of the Logbook of the World extension
(`ham2k-lotw` in ham2k/extensions, MIT), copied byte for byte.
