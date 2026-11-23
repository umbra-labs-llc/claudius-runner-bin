# claudius-runner (binaries)

The Homebrew tap and release builds of `claudius-runner`, which keeps one macOS virtual machine on your Mac for a
[Claudius](https://github.com/umbra-labs-llc/claudius) server's agents to build and test apps in. This repo holds
only the compiled program (Apple silicon, macOS 27 or later) and its formula; the source is private. The runner
does nothing without a one-time code from the Claudius it connects to.

## Install

In Claudius, open **Settings → Machines → Add this machine** and paste its command into Terminal. It is:

```sh
brew tap umbra-labs-llc/claudius-runner-bin https://github.com/umbra-labs-llc/claudius-runner-bin
brew install openai/tools/tart openai/tools/softnet umbra-labs-llc/claudius-runner-bin/claudius-runner
claudius-runner --url https://<your claudius>
```

Tart runs the VM and Softnet filters its network; naming them by their full names lets Homebrew trust their tap.
No Homebrew yet? Install it from [brew.sh](https://brew.sh) first.

The first start sets up the VM: it downloads macOS (about 35 GB) and builds it, which takes a while (keep the Mac
on power with the lid open). It asks for your password once so Softnet may filter the VM's network. Then it asks
for a code: press **Get a code** in the same sheet and paste it. Later starts are just `claudius-runner`.

## Update

```sh
brew upgrade claudius-runner
```

The runner says when a newer version is out. Upgrading while it runs is safe; the new version runs from its next
start.

## Releases

Each release has `claudius-runner-<version>-aarch64-apple-darwin.tar.gz` and its `.sha256`. They and
`Formula/claudius-runner.rb` are published by the runner's release workflow; nothing here is edited by hand.
