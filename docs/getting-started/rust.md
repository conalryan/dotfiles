# Rust

**rustup** manages the toolchain (and `rust-analyzer`, `clippy`, `rustfmt`). Neovim uses rustaceanvim and runs clippy on save. Pin a project's toolchain with `rust-toolchain.toml`.

## Daily commands

```sh
rustup update                        # update stable
rustup show                          # active toolchain
rustup component add clippy rustfmt rust-analyzer
rustup toolchain install nightly     # then: cargo +nightly <cmd>
```

```sh
cargo new app | cargo new lib --lib  # scaffold
cargo add serde -F derive            # add a dependency (cargo remove, cargo update)
cargo check                          # fastest compile check
cargo run [-- args] | cargo build --release
cargo test [name]                    # built-in tests (also runs doctests)
cargo nextest run                    # faster, cleaner test runner (doctests: cargo test --doc)
cargo clippy --all-targets -- -D warnings    # lints as errors
cargo fmt [--check]
cargo doc --open                     # docs for your crate and its dependencies
cargo tree -d                        # duplicate dependency versions
```

```sh
bacon                                # live check/clippy/test TUI (c, t, n keys switch jobs)
cargo watch -x check -x test         # re-run on file change
cargo llvm-cov --html --open         # coverage report
cargo expand                         # show macro expansion
cargo deny check                     # licences, bans, advisories (cargo deny init first)
cargo audit                          # vulnerable dependencies
cargo machete                        # unused dependencies
cargo binstall <tool>                # prebuilt cargo tools instead of compiling
```

In Neovim: `:RustLsp runnables`, `:RustLsp testables`, `:RustLsp expandMacro`, `<leader>Dc` to debug (codelldb), `K` hover, `<leader>ca` code actions. `Cargo.toml` shows latest versions via crates.nvim.

## Practice (10 min)

```sh
cd "$(mktemp -d)" && cargo new demo && cd demo
cargo add serde -F derive

cat > src/lib.rs <<'EOF'
pub fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn adds() {
        assert_eq!(add(2, 3), 5);
    }
}
EOF
cat > src/main.rs <<'EOF'
fn main() {
    println!("{}", demo::add(1, 2));
}
EOF

cargo run -q                         # prints 3
cargo nextest run                    # 1 passed
cargo clippy --all-targets -- -D warnings
cargo fmt --check
cargo tree --depth 1
```

Then: run `bacon` in one tmux pane and edit `src/lib.rs` in `nvim` in another. Break the test (`5` → `6`) and watch bacon fail; fix it and watch it pass. Pin the toolchain:

```sh
printf '[toolchain]\nchannel = "stable"\ncomponents = ["clippy", "rustfmt", "rust-analyzer"]\n' > rust-toolchain.toml
```

## Learn more

- [The Rust Book](https://doc.rust-lang.org/book/) · [Rust by Example](https://doc.rust-lang.org/rust-by-example/) · [Cargo Book](https://doc.rust-lang.org/cargo/) · [std docs](https://doc.rust-lang.org/std/)
- [Clippy lints](https://rust-lang.github.io/rust-clippy/master/) · [nextest](https://nexte.st/) · [bacon](https://dystroy.org/bacon/) · [cargo-deny](https://embarkstudios.github.io/cargo-deny/) · [cargo-llvm-cov](https://github.com/taiki-e/cargo-llvm-cov)
- [rustup book](https://rust-lang.github.io/rustup/) · [rustaceanvim](https://github.com/mrcjkb/rustaceanvim)
