# Node & TypeScript

Tools: **fnm** (Node versions), **Corepack** (pins pnpm via `packageManager`), **pnpm**, **tsx** (run TS), **Vitest** (tests), **bun** (optional runtime/installer). Formatters/linters: Prettier, oxlint, ESLint (run on save in Neovim).

## Daily commands

```sh
fnm install 24 && fnm default 24     # install Node and make it the default
fnm use 22                           # switch for this shell
echo 24 > .node-version              # auto-switch on cd for this project
fnm ls                               # installed versions
corepack enable                      # once per Node version; makes `pnpm` match packageManager
```

```sh
pnpm install                         # install (frozen lockfile in CI: pnpm install --frozen-lockfile)
pnpm add <pkg> | pnpm add -D <pkg>   # dependency / devDependency
pnpm remove <pkg>
pnpm up -i -L                        # interactive upgrade to latest
pnpm outdated | pnpm why <pkg>
pnpm <script> | pnpm run <script>    # run a package.json script
pnpm exec <bin>                      # run a locally installed binary
pnpm dlx <pkg>                       # one-off, like npx
pnpm -r <script> | pnpm --filter <name> <script>    # monorepo: all / one package
pnpm approve-builds                  # allow install scripts of dependencies (esbuild, sharp, ...)
pnpm audit                           # known vulnerabilities
```

```sh
pnpm exec tsc --noEmit               # type-check only
pnpm exec tsx file.ts                # run TypeScript directly (tsx watch file.ts to re-run)
pnpm exec vitest                     # watch mode (a to rerun all, f failed only, q quit)
pnpm exec vitest run -t "name"       # one test by name
pnpm exec vitest run --coverage      # needs @vitest/coverage-v8
bun install | bun run <script> | bun test | bunx <pkg>     # bun equivalents
node --inspect-brk file.js           # debug; attach with <leader>Dc in Neovim (port 9229)
```

## Practice (10 min)

```sh
cd "$(mktemp -d)" && mkdir ts-demo && cd ts-demo && git init -q
fnm use 24 && corepack enable
pnpm init
pnpm add -D typescript vitest tsx @types/node
pnpm approve-builds --all            # lets esbuild (used by vitest/tsx) run its install script

mkdir src
cat > src/sum.ts <<'EOF'
export const sum = (...n: number[]): number => n.reduce((a, b) => a + b, 0);
EOF
cat > src/sum.test.ts <<'EOF'
import { expect, test } from "vitest";
import { sum } from "./sum";

test("sums numbers", () => expect(sum(1, 2, 3)).toBe(6));
EOF
cat > src/main.ts <<'EOF'
import { sum } from "./sum";
console.log(sum(...process.argv.slice(2).map(Number)));
EOF
cat > tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "target": "es2022", "module": "esnext", "moduleResolution": "bundler",
    "strict": true, "noEmit": true, "skipLibCheck": true, "types": ["node"]
  },
  "include": ["src"]
}
EOF
pnpm pkg set scripts.test="vitest run" scripts.typecheck="tsc --noEmit" scripts.dev="tsx watch src/main.ts"

pnpm test                            # 1 passed
pnpm typecheck                       # no output = OK
pnpm exec tsx src/main.ts 4 5        # prints 9
pnpm dlx cowsay "done"               # one-off tool without installing
```

Then: open `src/sum.ts` in `nvim`, press `<leader>tn` on the test, break it on purpose, and watch `pnpm exec vitest` re-run.

## Learn more

- [fnm](https://github.com/Schniz/fnm) · [Corepack](https://nodejs.org/api/corepack.html) · [pnpm CLI](https://pnpm.io/cli/install) · [pnpm workspaces](https://pnpm.io/workspaces)
- [TypeScript handbook](https://www.typescriptlang.org/docs/handbook/intro.html) · [tsconfig reference](https://www.typescriptlang.org/tsconfig) · [tsx](https://tsx.is/)
- [Vitest guide](https://vitest.dev/guide/) · [oxlint](https://oxc.rs/docs/guide/usage/linter) · [Bun docs](https://bun.sh/docs)
