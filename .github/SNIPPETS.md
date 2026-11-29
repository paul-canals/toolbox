# SAS snippets

Every push to `master` generates `sasjs-macro-snippets.json` from the SAS
files in this repository and publishes it as a uniquely tagged prerelease.
The tag includes the source commit and workflow run identifiers; existing
releases and assets are not replaced. The prereleases are not marked latest.
Pull requests lint the SAS files and generate and validate snippets without
publishing releases. Lint uses the repository's `.sasjslint` configuration.
The workflow needs GitHub Actions `contents: write` permission to publish.

The workflow pins the published `@sasjs/cli` for reproducibility. Snippets are
generated from macro declarations and documentation in the repository's SAS
files; macros available only in a separately distributed catalogue are not
included.

To generate locally, install Node.js 24.15 or newer within the 24.x series
(or Node.js 26+) and run from the repository root. The CLI currently requires a
configuration file; this command creates one locally (do not overwrite an
existing configuration):

```sh
mkdir -p sasjs
node -e 'require("fs").writeFileSync("sasjs/sasjsconfig.json", JSON.stringify({macroFolders:["."],defaultTarget:"local",targets:[{name:"local",serverType:"SASJS",serverUrl:"http://localhost:5000",appLoc:"/toolbox"}]}), {flag:"wx"})'
npx --yes @sasjs/cli@10.6.0 snippets --outDirectory snippets
```

The file is written to `snippets/sasjs-macro-snippets.json`. The local target
satisfies CLI configuration; generation is local and does not connect to a
SAS server.
