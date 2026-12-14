#!/usr/bin/env node
// @ts-check
/**
 * h2k-i18n: push an app's English to i18n.ham2k.net, pull its translations,
 * and import the ones it already has (SPEC §6.2).
 *
 *   h2k-i18n push [--dry-run] [--force] [--allow-mass-removal]
 *   h2k-i18n pull [--commit]
 *   h2k-i18n import [--origin ai|human] [--no-approved] [--ai-model <name>] [--force]
 *
 * Every command takes --config <file>; the default is h2k-i18n.json beside
 * this script, and the paths in it are relative to the config file, so the
 * CLI does the same thing from any working directory. The token comes from
 * H2K_I18N_TOKEN and from nowhere else.
 *
 * Vendored: each app repo carries a copy of this file, so it uses nothing but
 * Node ≥ 20. The server refuses a copy older than its minimum (426) with a
 * message naming this file; copy the current one from the i18n.ham2k.net repo.
 *
 * Exit codes: 0 done, 1 refused or failed, 2 a usage mistake.
 */
import { execFileSync } from 'node:child_process'
import { existsSync, mkdirSync, readFileSync, realpathSync, writeFileSync } from 'node:fs'
import { basename, dirname, relative, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'

export const VERSION = '1.0.0'
const CLI_HEADER = 'X-H2K-I18n-CLI'
const TIMEOUT_MS = 120_000
/**
 * Keys whose object is one plural string, not a group of strings (§5.2):
 * slang's names for the CLDR categories. A test holds it equal to the
 * server's list, which this file cannot import.
 */
export const PLURAL_FORMS = new Set(['zero', 'one', 'two', 'few', 'many', 'other'])
/** How many problems a refusal prints before summarizing the rest. */
const PROBLEMS_SHOWN = 20

const USAGE = `h2k-i18n ${VERSION}: translations for Ham2K apps (i18n.ham2k.net)

  h2k-i18n push [--dry-run] [--force] [--allow-mass-removal]
  h2k-i18n pull [--commit]
  h2k-i18n import [--origin ai|human] [--no-approved] [--ai-model <name>] [--force]

Options for every command:
  --config <file>   h2k-i18n.json to use (default: the one beside this script)

The token is read from H2K_I18N_TOKEN.`

/** A refusal or failure to report on stderr, with the exit code it means. */
class CliError extends Error {
  /**
   * @param {string} message
   * @param {number} [exitCode]
   */
  constructor(message, exitCode = 1) {
    super(message)
    this.exitCode = exitCode
  }
}

// --- arguments and config --------------------------------------------------------

/**
 * @typedef {{ command: string | undefined, flags: Map<string, string | true> }} Args
 */

/** Value-taking options; every other `--x` is a switch. */
const VALUED = new Set(['config', 'origin', 'ai-model'])
/** Each command's options. A Map, so `toString` or `__proto__` is not a command. */
const ALLOWED = new Map([
  ['push', ['config', 'dry-run', 'force', 'allow-mass-removal']],
  ['pull', ['config', 'commit']],
  ['import', ['config', 'origin', 'approved', 'no-approved', 'ai-model', 'force']],
])

/**
 * @param {readonly string[]} argv
 * @returns {Args}
 */
export function parseArgs(argv) {
  /** @type {Map<string, string | true>} */
  const flags = new Map()
  /** @type {string | undefined} */
  let command
  for (let i = 0; i < argv.length; i++) {
    const arg = /** @type {string} */ (argv[i])
    if (arg === '-h' || arg === '--help') return { command: 'help', flags }
    if (arg === '--version') return { command: 'version', flags }
    if (arg.startsWith('--')) {
      const [name, inline] = /** @type {[string, string | undefined]} */ (arg.slice(2).split(/=(.*)/s, 2))
      if (!VALUED.has(name)) {
        if (inline !== undefined) throw new CliError(`--${name} takes no value`, 2)
        flags.set(name, true)
        continue
      }
      const value = inline ?? argv[++i]
      if (value === undefined || value.startsWith('--')) throw new CliError(`--${name} needs a value`, 2)
      flags.set(name, value)
    } else if (command === undefined) {
      command = arg
    } else {
      throw new CliError(`Unexpected argument '${arg}'`, 2)
    }
  }
  const allowed = command === undefined ? undefined : ALLOWED.get(command)
  if (allowed) {
    for (const name of flags.keys()) {
      if (!allowed.includes(name)) throw new CliError(`${command} does not take --${name}`, 2)
    }
  }
  return { command, flags }
}

/**
 * @typedef {object} Config
 * @property {string} server
 * @property {string} app
 * @property {string} source       Absolute path of the English.
 * @property {string} translations Absolute path with `{code}` for the file code.
 * @property {string[]} languages  File codes, in the order the app lists them.
 * @property {string | null} credits Absolute path of the credits file (§10.2); none, none written.
 * @property {string} dir          The config file's folder.
 */

/**
 * @param {string} file
 * @returns {Config}
 */
export function loadConfig(file) {
  if (!existsSync(file)) throw new CliError(`No config at ${file}. Pass --config <file>, or put h2k-i18n.json beside this script.`, 2)
  /** @type {unknown} */
  let parsed
  try {
    parsed = JSON.parse(readFileSync(file, 'utf8'))
  } catch (err) {
    throw new CliError(`${file} is not JSON: ${err instanceof Error ? err.message : String(err)}`, 2)
  }
  if (parsed === null || typeof parsed !== 'object' || Array.isArray(parsed)) throw new CliError(`${file} must be a JSON object`, 2)
  const raw = /** @type {Record<string, unknown>} */ (parsed)
  const dir = dirname(resolve(file))
  /** @param {string} key */
  const text = (key) => {
    const value = raw[key]
    if (typeof value !== 'string' || !value) throw new CliError(`${file}: '${key}' must be a non-empty string`, 2)
    return value
  }
  const translations = text('translations')
  if (!translations.includes('{code}')) throw new CliError(`${file}: 'translations' must contain {code}`, 2)
  const languages = raw.languages
  if (!Array.isArray(languages) || !languages.length || !languages.every((l) => typeof l === 'string' && /^[A-Za-z0-9_-]+$/.test(l))) {
    throw new CliError(`${file}: 'languages' must list the app's file codes`, 2)
  }
  if (raw.credits !== undefined && (typeof raw.credits !== 'string' || !raw.credits)) throw new CliError(`${file}: 'credits' must be a non-empty string when given`, 2)
  const server = text('server').replace(/\/+$/, '')
  /** @type {URL} */
  let url
  try {
    url = new URL(server)
  } catch {
    throw new CliError(`${file}: 'server' must be a URL`, 2)
  }
  // The token travels in every request: only over TLS, bar a server on this machine.
  const local = ['localhost', '127.0.0.1', '[::1]'].includes(url.hostname)
  if (url.protocol !== 'https:' && !(local && url.protocol === 'http:')) {
    throw new CliError(`${file}: 'server' must be https:// (http:// only for localhost)`, 2)
  }
  return {
    server,
    app: text('app'),
    source: resolve(dir, text('source')),
    translations: resolve(dir, translations),
    languages,
    credits: typeof raw.credits === 'string' ? resolve(dir, raw.credits) : null,
    dir,
  }
}

/**
 * @param {Config} config
 * @param {string} code
 */
function translationFile(config, code) {
  return config.translations.replaceAll('{code}', code)
}

// --- the server ------------------------------------------------------------------

/**
 * A call to `/api/v1`, answering the parsed JSON or throwing the server's
 * refusal as it worded it.
 *
 * @param {Config} config
 * @param {string} method
 * @param {string} path
 * @param {unknown} [body]
 * @returns {Promise<any>}
 */
async function call(config, method, path, body) {
  const token = process.env.H2K_I18N_TOKEN
  if (!token) throw new CliError('Set H2K_I18N_TOKEN to an i18n.ham2k.net token for this app.', 2)
  const url = `${config.server}/api/v1/apps/${encodeURIComponent(config.app)}${path}`
  /** @type {Response} */
  let res
  try {
    res = await fetch(url, {
      method,
      headers: {
        authorization: `Bearer ${token}`,
        [CLI_HEADER]: VERSION,
        accept: 'application/json',
        ...(body === undefined ? {} : { 'content-type': 'application/json' }),
      },
      body: body === undefined ? undefined : JSON.stringify(body),
      signal: AbortSignal.timeout(TIMEOUT_MS),
      // A redirect would carry the token to wherever it points.
      redirect: 'error',
    })
  } catch (err) {
    throw new CliError(`Could not reach ${config.server}: ${err instanceof Error ? err.message : String(err)}`)
  }
  /** @type {string} */
  let text
  try {
    text = await res.text()
  } catch (err) {
    throw new CliError(`${config.server} answered ${res.status}, then the connection failed: ${err instanceof Error ? err.message : String(err)}`)
  }
  /** @type {any} */
  let json
  try {
    json = text ? JSON.parse(text) : {}
  } catch {
    throw new CliError(`${config.server} answered ${res.status} with something that is not JSON`)
  }
  if (!res.ok) throw new CliError(refusal(res.status, json))
  return json
}

/**
 * The server's own words, and every key path it named.
 *
 * @param {number} status
 * @param {any} json
 */
function refusal(status, json) {
  const lines = [`${typeof json?.error === 'string' ? json.error : `The server answered ${status}`}${json?.code ? ` (${json.code})` : ''}`]
  const problems = Array.isArray(json?.details?.problems) ? json.details.problems : []
  for (const p of problems.slice(0, PROBLEMS_SHOWN)) lines.push(`  ${p.keyPath || '(file)'}: ${p.message}`)
  if (problems.length > PROBLEMS_SHOWN) lines.push(`  … and ${problems.length - PROBLEMS_SHOWN} more`)
  return lines.join('\n')
}

// --- git -------------------------------------------------------------------------

/**
 * @param {string} cwd
 * @param {string[]} args
 * @param {boolean} [trim]
 * @returns {{ ok: true, out: string } | { ok: false, reason: string }} Stdout, or git's own reason.
 */
function gitRun(cwd, args, trim = true) {
  try {
    const out = execFileSync('git', args, { cwd, encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'] })
    return { ok: true, out: trim ? out.trim() : out }
  } catch (err) {
    const stderr = /** @type {{ stderr?: unknown }} */ (err).stderr
    const reason = typeof stderr === 'string' && stderr.trim() ? stderr.trim() : err instanceof Error ? err.message : String(err)
    return { ok: false, reason }
  }
}

/**
 * @param {string} cwd
 * @param {string[]} args
 * @returns {string | null} Trimmed stdout, or null when git fails (no repo, no git).
 */
function git(cwd, args) {
  const r = gitRun(cwd, args)
  return r.ok ? r.out : null
}

/**
 * The branch HEAD is on. Detached, as a CI checkout can be, the branch is
 * the one GitHub Actions says it checked out, but only while HEAD is the
 * commit it checked out: after a later checkout the variable names a branch
 * this tree is no longer on.
 *
 * @param {string} cwd
 * @param {string | null} sha HEAD's commit.
 */
function currentBranch(cwd, sha) {
  const branch = git(cwd, ['rev-parse', '--abbrev-ref', 'HEAD'])
  if (branch && branch !== 'HEAD') return branch
  const env = process.env
  if (env.GITHUB_REF_TYPE === 'branch' && env.GITHUB_REF_NAME && sha && env.GITHUB_SHA === sha) return env.GITHUB_REF_NAME
  return null
}

// --- push ------------------------------------------------------------------------

/**
 * Only `main` is translated (§6.1): from another branch, or with the source
 * file edited and uncommitted, push refuses unless forced, so translators
 * never see English that is not on `main`.
 *
 * @param {Config} config
 * @param {Map<string, string | true>} flags
 */
async function push(config, flags) {
  const force = flags.has('force')
  const dryRun = flags.has('dry-run')
  if (!existsSync(config.source)) throw new CliError(`No English at ${config.source}`)
  const content = readFileSync(config.source, 'utf8')

  // Asked of the English's own folder: that is the repo whose main it must be on.
  const cwd = dirname(config.source)
  const repo = git(cwd, ['rev-parse', '--show-toplevel'])
  const sha = repo ? git(cwd, ['rev-parse', 'HEAD']) : null
  const branch = repo ? currentBranch(cwd, sha) : null
  if (!force) {
    if (!repo) throw new CliError('Not in a git repository, so this cannot be the English on main. Pass --force to push it anyway.')
    if (branch !== 'main') throw new CliError(`Only main is translated, and this is ${branch ?? 'a detached HEAD'}. Pass --force to push it anyway.`)
    const status = gitRun(cwd, ['status', '--porcelain', '--', config.source])
    if (!status.ok) throw new CliError(`git could not say whether ${relative(process.cwd(), config.source)} is committed: ${status.reason}. Pass --force to push it anyway.`)
    if (status.out) throw new CliError(`${relative(process.cwd(), config.source)} has changes not committed to main. Commit them, or pass --force.`)
  }

  /** @type {import('../src/shared/api-types.ts').PushResponse} */
  const res = await call(config, 'POST', '/source', {
    files: { '': content },
    gitRef: branch,
    gitSha: sha,
    dryRun,
    allowMassRemoval: flags.has('allow-mass-removal'),
  })
  const c = res.counts
  console.log(`${dryRun ? 'Would push' : 'Pushed'} ${config.app}${branch ? ` from ${branch}${sha ? ` ${sha.slice(0, 7)}` : ''}` : ''}: ` +
    `${c.added} added, ${c.changed} changed, ${c.retired} retired, ${c.restored} restored, ${c.unchanged} unchanged`)
  if (res.keys) {
    for (const change of /** @type {const} */ (['added', 'changed', 'retired', 'restored'])) {
      for (const key of res.keys[change]) console.log(`  ${change.padEnd(8)} ${key}`)
    }
  }
  if (res.massRemoval) {
    console.log('A real push would be refused: it retires more than 10% of the strings. Check it is the right file, or pass --allow-mass-removal.')
  }
}

// --- pull ------------------------------------------------------------------------

/**
 * Leaf texts by key path. A plural is one text: an object whose keys are all
 * plural forms, as slang writes it.
 *
 * @param {unknown} node
 * @param {string} [path]
 * @param {Map<string, string>} [out]
 */
export function leaves(node, path = '', out = new Map()) {
  if (node !== null && typeof node === 'object' && !Array.isArray(node)) {
    const keys = Object.keys(node)
    if (keys.length && keys.every((k) => PLURAL_FORMS.has(k))) {
      out.set(path, JSON.stringify(node))
      return out
    }
    for (const [key, value] of Object.entries(node)) leaves(value, path ? `${path}.${key}` : key, out)
    return out
  }
  out.set(path, JSON.stringify(node))
  return out
}

/**
 * How many keys were added, changed or removed between two versions of a file.
 *
 * @param {string | null} before
 * @param {string} after
 */
export function changedKeys(before, after) {
  return changedPaths(before, after).size
}

/**
 * The keys added, changed or removed between two versions of a file, as
 * dotted paths the way the file writes them. Text that does not parse counts
 * every key of the other side.
 *
 * @param {string | null} before
 * @param {string} after
 * @returns {Set<string>}
 */
export function changedPaths(before, after) {
  /** @param {string | null} text */
  const parse = (text) => {
    try {
      return text === null ? new Map() : leaves(JSON.parse(text))
    } catch {
      return new Map()
    }
  }
  const a = parse(before)
  const b = parse(after)
  const out = new Set()
  for (const [key, value] of b) if (a.get(key) !== value) out.add(key)
  for (const key of a.keys()) if (!b.has(key)) out.add(key)
  return out
}

/**
 * The credits file as the app keeps it (§10.2): a person per line, a
 * language per line, so a change reads as one line in a diff. Throws on a
 * shape it cannot write, which the caller reports before writing anything.
 *
 * @param {unknown} credits
 * @param {readonly string[]} languages
 * @returns {string}
 */
export function formatCredits(credits, languages) {
  const bad = (/** @type {string} */ why) => new CliError(`The server sent a credits file this CLI cannot write (${why}); nothing was written.`)
  if (credits === null || typeof credits !== 'object') throw bad('not an object')
  const { people, languages: byLanguage } = /** @type {{ people?: unknown, languages?: unknown }} */ (credits)
  if (!Array.isArray(people)) throw bad("no 'people'")
  if (byLanguage === null || typeof byLanguage !== 'object' || Array.isArray(byLanguage)) throw bad("no 'languages'")
  const person = people.map((p, i) => {
    if (p === null || typeof p !== 'object' || Array.isArray(p)) throw bad(`person ${i}`)
    const fields = Object.entries(p)
    if (!fields.length || fields.some(([k, v]) => !['name', 'callsign'].includes(k) || typeof v !== 'string')) throw bad(`person ${i}`)
    return `    { ${fields.map(([k, v]) => `${JSON.stringify(k)}: ${JSON.stringify(v)}`).join(', ')} }`
  })
  const lists = languages.map((code) => {
    const list = /** @type {Record<string, unknown>} */ (byLanguage)[code]
    if (!Array.isArray(list) || !list.every((i) => Number.isInteger(i) && i >= 0 && i < people.length)) throw bad(`'${code}'`)
    return `    ${JSON.stringify(code)}: [${list.join(', ')}]`
  })
  /** @param {string[]} lines @param {string} open @param {string} close */
  const block = (lines, open, close) => (lines.length ? `${open}\n${lines.join(',\n')}\n  ${close}` : `${open}${close}`)
  return `{\n  "people": ${block(person, '[', ']')},\n  "languages": ${block(lists, '{', '}')}\n}\n`
}

/**
 * Checks the export's `coauthors` and `authors` (§6.4) before anything is
 * written, as `formatCredits` does the credits: a malformed answer would
 * otherwise commit with no trailers, and credit would be lost unnoticed. A
 * language missing from `authors` is fine: no one there asked for credit.
 *
 * @param {import('../src/shared/api-types.ts').ExportResponse} res
 */
export function checkCoauthors(res) {
  const bad = (/** @type {string} */ why) => new CliError(`The server sent co-authors this CLI cannot read (${why}); nothing was written.`)
  const plain = (/** @type {unknown} */ v) => v !== null && typeof v === 'object' && !Array.isArray(v)
  if (!Array.isArray(res.coauthors) || !res.coauthors.every((l) => typeof l === 'string')) throw bad("'coauthors' is not a list of lines")
  if (!plain(res.authors)) throw bad("'authors' is not an object")
  for (const [code, keys] of Object.entries(res.authors)) {
    if (!plain(keys)) throw bad(`'authors.${code}'`)
    for (const list of Object.values(keys)) if (!Array.isArray(list) || !list.every((i) => Number.isInteger(i))) throw bad(`'authors.${code}'`)
  }
}

/**
 * The trailer lines for the keys a pull changed (§10.3): each opted-in
 * author or approver once, in the server's order, and how many lines were
 * dropped as not one `Name <address>`. A changed path the server does not
 * key is a group the CLI reads as one plural (only plural-form keys in it,
 * though the English makes them strings): it stands for every key under it.
 *
 * @param {import('../src/shared/api-types.ts').ExportResponse} res
 * @param {Map<string, Set<string>>} changed  Changed key paths per file code.
 * @returns {{ trailers: string[], dropped: number }}
 */
export function coauthorTrailers(res, changed) {
  /** @type {Set<number>} */
  const found = new Set()
  for (const [code, paths] of changed) {
    const authors = Object.hasOwn(res.authors, code) ? res.authors[code] : undefined
    if (!authors) continue
    for (const path of paths) {
      const keys = Object.hasOwn(authors, path) ? [path] : Object.keys(authors).filter((k) => k.startsWith(`${path}.`))
      for (const key of keys) for (const i of /** @type {number[]} */ (authors[key])) found.add(i)
    }
  }
  /** @type {string[]} */
  const trailers = []
  let dropped = 0
  for (const i of [...found].sort((a, b) => a - b)) {
    const line = res.coauthors[i]
    // A control character would end the trailer block (a line break) or fail the commit (a NUL).
    if (typeof line === 'string' && /^[^\x00-\x1f\x7f<>]+ <[^\s<>]+@[^\s<>]+>$/.test(line)) trailers.push(`Co-authored-by: ${line}`)
    else dropped += 1
  }
  return { trailers, dropped }
}

/**
 * Writes each of the app's languages as the server exports it, and the
 * credits file when the config names one, only where the bytes differ. With
 * --commit, commits every one of them whose bytes differ from HEAD's,
 * including one an earlier pull wrote and nobody committed, counts its keys
 * against HEAD, and adds a Co-authored-by trailer for each opted-in author
 * or approver of a changed key (§10.3); it never pushes.
 *
 * @param {Config} config
 * @param {Map<string, string | true>} flags
 */
async function pull(config, flags) {
  const commit = flags.has('commit')
  const repo = commit ? git(config.dir, ['rev-parse', '--show-toplevel']) : null
  if (commit && !repo) throw new CliError('--commit needs a git repository.')

  /** @type {import('../src/shared/api-types.ts').ExportResponse} */
  const res = await call(config, 'GET', `/export?languages=${encodeURIComponent(config.languages.join(','))}`)
  // Every file is checked before any is written, so a short answer leaves the tree as it was.
  const missing = config.languages.filter((code) => typeof res.files?.[code] !== 'string')
  if (missing.length) throw new CliError(`The server sent no file for ${missing.map((c) => `'${c}'`).join(', ')}; nothing was written.`)
  const credits = config.credits === null ? null : formatCredits(res.credits, config.languages)
  checkCoauthors(res)

  /** @type {string[]} */
  const toCommit = []
  /** @type {string[]} */
  const summary = []
  /** @type {Map<string, Set<string>>} */
  const changed = new Map()
  let wrote = 0
  /** @param {string} file @param {string} content */
  const write = (file, content) => {
    try {
      mkdirSync(dirname(file), { recursive: true })
      writeFileSync(file, content)
    } catch (err) {
      throw new CliError(`Could not write ${relative(process.cwd(), file)}: ${err instanceof Error ? err.message : String(err)}`)
    }
    wrote += 1
  }
  for (const code of config.languages) {
    const content = /** @type {string} */ (res.files[code])
    const file = translationFile(config, code)
    const before = existsSync(file) ? readFileSync(file, 'utf8') : null
    const omitted = res.omitted?.[code] ?? []
    const note = omitted.length ? `; ${omitted.length} left out, their English changed (${omitted.slice(0, 5).join(', ')}${omitted.length > 5 ? ', …' : ''})` : ''
    // What the commit would change: against HEAD's copy, which an uncommitted earlier pull leaves behind.
    const base = commit ? committed(file) : before
    if (before !== content) write(file, content)
    if (base === content) {
      console.log(`  ${code.padEnd(6)} unchanged${note}`)
      continue
    }
    const paths = changedPaths(base, content)
    changed.set(code, paths)
    const n = paths.size
    const label = n ? `${n} key${n === 1 ? '' : 's'} changed` : base === null ? 'new' : 'reformatted'
    toCommit.push(file)
    summary.push(n ? `${code} ${n}` : `${code} ${label}`)
    console.log(`  ${code.padEnd(6)} ${label}${before === content ? ', already written' : ''}${note}`)
  }
  if (config.credits !== null && credits !== null) {
    const file = config.credits
    const before = existsSync(file) ? readFileSync(file, 'utf8') : null
    const base = commit ? committed(file) : before
    if (before !== credits) write(file, credits)
    if (base !== credits) {
      toCommit.push(file)
      summary.push('credits')
      console.log(`  credits changed${before === credits ? ', already written' : ''}`)
    }
  }

  if (!toCommit.length) {
    console.log(`Pulled ${config.app}: nothing changed.`)
    return
  }
  const { trailers, dropped } = coauthorTrailers(res, changed)
  console.log(`Pulled ${config.app}: ${summary.join(', ')}`)
  for (const line of trailers) console.log(`  ${line}`)
  if (dropped) console.error(`  ${dropped} co-author${dropped === 1 ? '' : 's'} left out: the server sent no usable 'Name <address>' line; tell the i18n.ham2k.net maintainers.`)
  if (!commit) return
  const cwd = /** @type {string} */ (repo)
  const title = `Translations from i18n.ham2k.net: ${summary.join(', ')}`
  const message = trailers.length ? `${title}\n\n${trailers.join('\n')}` : title
  const added = gitRun(cwd, ['add', '--', ...toCommit])
  const done = added.ok ? gitRun(cwd, ['commit', '--only', '-m', message, '--', ...toCommit]) : added
  if (!done.ok) {
    throw new CliError(`${wrote ? 'The files are written, but git' : 'git'} could not commit them: ${done.reason}\nCommit by hand: ${message}`)
  }
  console.log(`Committed: ${title}`)
}

/**
 * A file as HEAD has it, or null when HEAD has none.
 *
 * @param {string} file
 */
function committed(file) {
  const dir = dirname(file)
  if (!existsSync(dir)) return null
  // Untrimmed: the bytes are compared with the server's.
  const r = gitRun(dir, ['show', `HEAD:./${basename(file)}`], false)
  return r.ok ? r.out : null
}

// --- import ----------------------------------------------------------------------

/**
 * The app's existing files, one language per request (§6.6). A language
 * without a file is skipped and said so; the first refusal stops the rest.
 *
 * @param {Config} config
 * @param {Map<string, string | true>} flags
 */
async function importFiles(config, flags) {
  const origin = flags.get('origin') ?? 'ai'
  if (origin !== 'ai' && origin !== 'human') throw new CliError("--origin must be 'ai' or 'human'", 2)
  if (flags.has('approved') && flags.has('no-approved')) throw new CliError('Pass --approved or --no-approved, not both', 2)
  const aiModel = flags.get('ai-model')
  const body = { origin, approved: !flags.has('no-approved'), aiModel: typeof aiModel === 'string' ? aiModel : null, force: flags.has('force') }

  const present = config.languages.filter((code) => existsSync(translationFile(config, code)))
  if (!present.length) {
    throw new CliError(`No translation files at ${relative(process.cwd(), config.translations)} for any of ${config.languages.join(', ')}; nothing was imported.`)
  }
  for (const code of config.languages) {
    const file = translationFile(config, code)
    if (!present.includes(code)) {
      console.log(`  ${code.padEnd(6)} no file at ${relative(process.cwd(), file)}, skipped`)
      continue
    }
    /** @type {import('../src/shared/api-types.ts').ImportResponse} */
    const res = await call(config, 'POST', '/import', { files: { [code]: readFileSync(file, 'utf8') }, ...body })
    const r = res.languages[code]
    if (!r) throw new CliError(`The server answered nothing for '${code}'.`)
    console.log(`  ${code.padEnd(6)} ${r.approved} approved, ${r.suggested} suggested, ${r.unchanged} unchanged` +
      (r.skipped.length ? `, ${r.skipped.length} skipped (${r.skipped.slice(0, 3).map((s) => s.key).join(', ')}${r.skipped.length > 3 ? ', …' : ''})` : ''))
  }
  console.log(`Imported ${config.app}: ${present.length} of ${config.languages.length} languages.`)
}

// --- main ------------------------------------------------------------------------

/**
 * @param {readonly string[]} argv
 * @returns {Promise<number>}
 */
export async function main(argv) {
  try {
    const { command, flags } = parseArgs(argv)
    if (command === 'help') {
      console.log(USAGE)
      return 0
    }
    if (command === 'version') {
      console.log(VERSION)
      return 0
    }
    if (command === undefined || !ALLOWED.has(command)) {
      console.error(command === undefined ? USAGE : `Unknown command '${command}'.\n\n${USAGE}`)
      return 2
    }
    const configFlag = flags.get('config')
    const config = loadConfig(
      typeof configFlag === 'string' ? resolve(configFlag) : resolve(dirname(fileURLToPath(import.meta.url)), 'h2k-i18n.json'),
    )
    if (command === 'push') await push(config, flags)
    else if (command === 'pull') await pull(config, flags)
    else if (command === 'import') await importFiles(config, flags)
    else throw new Error(`No handler for '${command}'`)
    return 0
  } catch (err) {
    if (err instanceof CliError) {
      console.error(err.message)
      return err.exitCode
    }
    throw err
  }
}

// Run, unless imported (the tests import its helpers). Compared as real paths:
// through a symlinked folder (macOS's /var is /private/var) argv[1] and the
// module's URL name the same file differently, and a plain comparison would
// exit 0 having done nothing.
if (process.argv[1] && realpathSync(process.argv[1]) === realpathSync(fileURLToPath(import.meta.url))) {
  process.exitCode = await main(process.argv.slice(2))
}
