import cue, { memfs } from 'cuelang-js'

await memfs.writeFileSync('/main.cue', 'hello: "world"');
const result = await cue('export', ['/config.cue'], {"--out": "json"})
