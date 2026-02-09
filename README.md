# dwell

Server setup automation CLI. Embeds Python scripts into a single static Go binary and executes them via mise at runtime.

## Usage

```sh
# WiP
```

## Build

### Bootstrap

This is a **mise-based project**. Bootstrap with:

#### 1. Install mise if you don't have it

```sh
curl https://mise.run | sh
```

or via *Homebrew*:

```sh
brew install mise
```

#### 2. Install project tools (go, just)

```
mise install
```

#### 3. **Optional:** Enable mise auto-activation so tools are available when you `cd` into the project:

`zsh`:

```sh
echo 'eval "$(mise activate zsh)"' >> ~/.zshrc
```

`bash`:

```sh
echo 'eval "$(mise activate bash)"' >> ~/.bashrc
```

### Build

```sh
just install    # build and install to /usr/local/bin
just build      # production build (static, stripped)
just dev        # dev build (faster, with debug symbols)
just run --help # run without building
```

# Roadmap

- **Get rid of embedded scripts**:
    - [ ] Make `.config/dwell/scripts` for scripts storage (only `bootstrap` is hardcoded)
    - [ ] Make dynamic subcommand generation based on this storage
    - [ ] `dwell add` for local scripts
    - [ ] `dwell add-remote` for remote script git repo
    - [ ] `dwell add-remote-script` for remote script via url (download via `wget` / `curl`)

- More executors:
    - [ ] `.sh` scripts
    - [ ] any `mise`-based
