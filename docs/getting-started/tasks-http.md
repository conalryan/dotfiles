# Task runner & HTTP tools

**just** (per-repo commands), **watchexec** (re-run on change), **hyperfine** (benchmark), **httpie / xh** (HTTP), **jq** (JSON). Bruno is the GUI client for saved API collections.

## just

A `justfile` at the repo root gives every project the same entry points.

```sh
just                      # runs the first recipe (use a `default` recipe that lists)
just --list               # recipes with their doc comments
just test                 # run a recipe
just greet Ada            # recipes can take arguments
just --fmt --unstable     # format the justfile
```

Recipe syntax: `name args: dependencies` followed by indented shell lines. `@` hides the echoed command. `{{var}}` interpolates.

## watchexec

```sh
watchexec -e ts,tsx -- pnpm test                # re-run on changes to .ts/.tsx
watchexec -w src -r -- cargo run                # watch a dir, restart the process each time
watchexec --clear -- uv run pytest -q           # clear the screen between runs
```

## hyperfine

```sh
hyperfine 'rg TODO' 'grep -r TODO .'            # compare commands
hyperfine --warmup 3 --runs 20 'node app.js'
hyperfine --export-markdown bench.md 'cmd1' 'cmd2'
```

## httpie (`http`) and xh

Same syntax: `key==value` query, `key=value` JSON string, `key:=1` raw JSON, `Header:value`.

```sh
xh httpbin.org/get name==ada                    # GET with query
xh post httpbin.org/post name=ada age:=36       # JSON body {"name":"ada","age":36}
xh get api.example.com/me Authorization:"Bearer $TOKEN"
xh -d httpbin.org/image/png > out.png           # download
xh httpbin.org/get | jq .args                   # pipe to jq (output is JSON when piped)
http --follow httpbin.org/redirect/2            # httpie: follow redirects
```

## Practice (5 min)

```sh
cd "$(mktemp -d)"
cat > justfile <<'EOF'
default:
    @just --list

# Say hello
greet name="world":
    @echo "hello {{name}}"

# Run the checks
check: greet
    @echo "checks passed"
EOF

just                                  # lists the recipes
just greet Ada                        # hello Ada
just check                            # runs greet, then check

hyperfine --warmup 1 'sleep 0.1' 'sleep 0.2'

echo "v1" > note.txt
watchexec -e txt -- cat note.txt      # in another pane: echo "v2" > note.txt   (Ctrl-C to stop)

xh post httpbin.org/post name=ada age:=36
xh httpbin.org/get name==ada | jq .args
```

## Learn more

- [just manual](https://just.systems/man/en/) · [watchexec](https://watchexec.github.io/) · [hyperfine](https://github.com/sharkdp/hyperfine)
- [HTTPie docs](https://httpie.io/docs/cli) · [xh](https://github.com/ducaale/xh) · [jq manual](https://jqlang.github.io/jq/manual/) · [Bruno docs](https://docs.usebruno.com/)
