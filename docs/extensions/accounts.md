# Accounts & sync

An **account** is a login the operator keeps in the platform keychain and
your hooks read from their context. A **sync transport** moves the app's
log to a server and back. [How hooks work](hooks.md) covers registration,
keys, priority and `ctx`.

## `account`

**For:** credentials for a service your extension talks to: a username and
password, an API key the operator was issued, an OAuth login. The app
renders the connection screen, stores what the operator enters in the
platform keychain, and hands it to your hooks on `ctx.account`. You never
store a password yourself.

**Called:** the app reads the registration to build its Accounts list and
calls `testCredentials` when the operator connects.

```ts
interface AccountHook {
  label: Localizable<string>
  description?: Localizable<string>
  kvKey?: string                       // defaults to your key; else your key or <key>_suffix
  fields?: Localizable<AccountField[]> // { key, label, type: 'text' | 'email' | 'secret' | 'file', preface?, postface?, accept?, maxBytes? }
  oauth2?: OAuth2Config | ((args, ctx) => OAuth2Config)
  synchronizable?: boolean
  testCredentials(credentials: Record<string, string>, ctx): Promise<string>
}
```

```ts
registerHook("account", {
  hook: {
    label: "HamQTH",
    description: (_, ctx) => createTranslator(resources, ctx.locale ?? "en")("accountDescription"),
    fields: [
      { key: "username", label: "Username", type: "text" },
      { key: "password", label: "Password", type: "secret" },
    ],
    async testCredentials(credentials, ctx) {
      const session = await logIn(credentials)
      await host.setAccountSession({ sessionId: session.id, expiresAt: session.expiresAt })
      return `Connected as ${credentials.username}`
    },
  },
})
```

- **`label`, `description` and `fields`** take a plain value or a function
  `(args, ctx) => value`, called like any hook method, so they can be
  localized from `ctx.locale`.
- **A `file` field** holds a file the operator picks, such as a signing
  certificate. Your hooks find its bytes in Base64 at
  `credentials[key]`, and its file name at `credentials["<key>:name"]`,
  so give no other field that key.
  Decode it with the SDK's `base64ToBytes`: desktop and mobile builds have
  no `atob`.
  `accept: { extensions, mimeTypes }` tells the picker what to offer first,
  as a hint some platforms ignore, so check what you are handed; without
  `extensions` it offers every file.
  `maxBytes` refuses a larger file; no file field holds more than 64 KiB.
  Parsing the file, and asking for any password it needs in a `secret`
  field beside it, are yours.
- **A `certificate` field** holds a signing certificate whose private key
  your extension never sees. The operator picks a PKCS#12 file (`.p12`) and
  types its password, and the app opens it on Save and on Test. It keeps the
  key itself, on this device, and stores neither the file nor the password.
  Extension API 32.
  - **Read the certificate** with `readAccountCertificate(credentials, key)`:
    its DER bytes, its serial number in decimal, its validity in
    milliseconds, and its subject and issuer attributes and its extensions,
    each keyed by OID. Its file name is at `credentials["<key>:name"]`.
  - **Sign** with `host.sign(key, data, hash)` (see [host.md](host.md)).
  - **What opens:** one RSA key and exactly one certificate that matches it,
    in the PBES2 (AES) or the older RC2 and 3DES encryption. The operator is
    told when the password is wrong, when the file holds no key, and when it
    is not a `.p12`.
- **`testCredentials`** answers a sentence for the operator. Throw, or
  answer a sentence that says so, when the login fails; the app shows it.
- **`host.setAccountSession(session)`** stores a session (a token, an
  expiry) beside the credentials, in the keychain. Your hooks then find both
  on `ctx.account.credentials` and `ctx.account.session`. A session is at
  most **16,384 characters** of JSON; a larger one throws, and the one
  stored before stays. A bundle keeps a session for at most **32 accounts**,
  and a `setAccountSession` for one more throws.
- **`oauth2`** is `{ issuer, clientId, redirectUrl, webhookRedirectUrl?,
  scopes }` and the app runs the whole PKCE flow itself. `redirectUrl` is
  the native custom-scheme redirect, `com.ham2k.logger.<edition>.auth://…`,
  which the OS delivers as a deep link on macOS, iOS and Android; register
  one per edition with the provider, and give the configuration as a
  function of `ctx` so it can read `ctx.edition`. `webhookRedirectUrl` is
  the relay callback the app uses instead on Web, Linux and Windows; without
  it those three platforms cannot start the login at all. The issuer's host,
  and those of the authorization and token endpoints its discovery document
  names, must be in your `domains`, over https and off the local network,
  and the document must name your `issuer` as its own; otherwise the login
  does not start. The account pane names the issuer's host and your
  extension before the operator signs in. A client Ham2K registered for one
  of its own extensions (SOTA's `polo`, SpotterBot's `halo`) signs in for
  that extension alone: the login does not start when the issuer or either
  endpoint is that client's host, or when `redirectUrl` or
  `webhookRedirectUrl` is one of that extension's own custom-scheme
  redirects. The app takes a code only on the custom-scheme redirect the
  login sent, and not when the provider says another issuer gave it. On Web,
  Linux and Windows every provider's code reaches the app at the same relay
  URL, so only that `iss` (RFC 9207) tells your provider's code from
  another's: a provider that sends it keeps its codes out of other
  extensions' logins.
- **`synchronizable: true`** syncs the stored credentials across the
  operator's Apple devices through iCloud Keychain; false keeps them on the
  device. No effect elsewhere. Set it only for a login that is genuinely the
  same on every device, never for a per-device identifier or a bearer token.
  A synchronizable and a non-synchronizable item are distinct keychain
  entries, so the flag must stay the same for a `kvKey`'s whole lifetime;
  flipping it hides the old entry and the credentials must be entered again.
- A `kvKey` outside your namespace is ignored, and the account is stored
  under the hook's key instead; a read or a session write naming another
  extension's key is refused.

A settings panel shows the account's connection status with a field of
`fieldType: 'account'` ([Settings panels](settings.md#the-account-field-type)),
which opens this account's own dialog; it never defines or stores the
account itself. A `secret` settings field is for a bare API key with no
login behind it; a login belongs here.

**Examples:** `k2hrc-hamqth` in the SDK's samples; `ham2k-qrz` (username and
password) and `ham2k-sota` (OAuth) in
[ham2k/extensions](https://github.com/ham2k/extensions).

## `syncTransport`

**For:** moving sync payloads over the network. The app owns the sync loop,
the batching and the dirty flags; the transport only sends an
already-selected payload and returns the reply, so sync keeps working even
if the runtime is wedged. One transport exists, Ham2K's own LoFi; the seam
is documented so a reader knows what it is, not because a second is
expected soon. The app takes it from `ham2k-lofi` alone: a `syncTransport`
any other extension registers is refused, with a line in the log.

**Called:** one hook, the registered transport, by the app's sync engine.
`SyncTransportHook` in `dist/index.d.ts` is the contract; the required
methods are `sync`, `getAccountData`, `linkClient` and
`linkClientWithEmail`, and the rest (`setAccountEmail`,
`resendAccountEmail`, `findLinkRequest`, `findLinkRequestByClient`,
`approveLinkRequest`, `moveToNewClient`, `createSubscription`,
`submitReport`, `uploadStashFile`, `listStashFiles`, `emailStashLink`, and
the shared-operation calls below) are optional. The conventions every
method follows:

- **A rejection is data, not a throw**: `{ error, error_status }`. Every one
  of these methods reports to an operator in the middle of an action.
- **`sync`** passes `claims` through beside `operations` and `qsos`, both
  ways, once the server's reply has said it takes them
  (`meta.flags.claims`), and `importFiles`, the log files the account
  imported, once it has said it takes those (`meta.flags.imports`;
  Extension API 33).
- **`importFileCopyRequest`** (Extension API 33) answers the request that
  reaches the account's copy of a log file it imported, through one of its
  synced `importFiles` rows by `uuid`: `{ url, headers }`. The app sends it
  itself, the file never passing through the extension, and asks again with
  `renew: true` when the headers are refused (401). The service answers
  `HEAD` with 200 when it holds the copy and 404 when not, `GET` with the
  gzipped file, and stores a `PUT`'s gzipped body; a row it does not hold
  yet answers 409. The URL must be on one of the extension's `domains`.
- **`linkClient` must not mail anything.** It asks to join another account
  and answers a pending challenge code, an immediately active permission for
  an already-permitted account, or a blank permission for QR linking; an
  expiring code re-requests through the same call. The app shows the code
  on screen and offers email as a separate choice; `linkClientWithEmail` is
  the one call that mails. `setAccountEmail` and `resendAccountEmail` change
  the address that identifies the account, which stays pending until the
  operator opens a mailed confirmation. The `findLinkRequest*` and
  `approveLinkRequest` methods are the confirming side, where this device
  admits another into its own account, from a typed code or from the deep
  link a requesting device's QR code carries; `approveLinkRequest` must be
  given the `challenge_token` for a blank permission, which is what binds it
  to this account.
- **`moveToNewClient`** is both sides of that at once: it registers a new
  client under the `key` it is given, approves it onto the current account
  as the current client, and only then becomes the new client. A failure
  leaves the device as it was.
- **`createSubscription`** hands the server a store purchase, named by its
  `channel_reference`, to attach to the account. The server checks it with
  the store itself, so the transport never asserts a plan.
- **`uploadStashFile`** takes one file and the `groupUuid` of its batch,
  minted by the app since the sandbox has no uuid source, and is called once
  per file, since a call's timeout does not stop a hook and a whole batch in
  one call would go on uploading unseen. It answers `{ uploaded: true }` or
  `{ error }`, with `fatal: true` on any failure but the server refusing that
  one file, so the app stops instead of failing every remaining file the
  same way; no answer means the file may have arrived. `listStashFiles`
  answers the server's `{ stash_files: [...] }`, newest first;
  `emailStashLink` mails the account's own address a link. All three own the
  same sync gate `submitReport` does.
- **`submitReport`** files a report the app composed; the transport adds who,
  where and what build, and owns the account gate.
- **Shared operations** (API 33): `listSharedOperations`,
  `joinSharedOperation`, `leaveSharedOperation` and `copySharedOperation` are
  this device's own; `syncSharedOperation`, `listMembers` and `putMember`
  reach an operation it is a member of; `getSharing` reads the join code for
  managers, and for the owner's devices with `own`; `startSharing`,
  `setAutoAdmit`, `rotateJoinCode` and `endSharing` are the owner's. The app
  names an operation by its uuid, and the transport works out the route,
  including which it means when this account also holds an operation of that
  uuid: a member's call means the shared one, an owner's its own. A
  `joinSharedOperation` with no `call` is labeled with the account's. A
  sharing change carries `at`, when the operator made it, in milliseconds,
  since it may reach the server hours later. A refusal keeps the server's
  answer beside `error` and `error_status`: its `code`, and for a sync round
  what the server took before refusing it. A server error throws, as it does
  for `sync`.
- **Operations members kept** (API 34): on the owner's own devices, `sync`
  answers `proposed_operations`, each operation of the account that members'
  devices kept while the owner's were away, with what waits counted; the app
  confirms one by uploading it. `getProposedOperation` reads what waits, for
  the operator to see before accepting.
