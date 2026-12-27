# Written by claudius-runner's release workflow on each version tag: don't edit it here.
class ClaudiusRunner < Formula
  desc "Keeps one macOS VM on this Mac for Claudius's agents to build and test in"
  homepage "https://github.com/umbra-labs-llc/claudius-runner-bin"
  url "https://github.com/umbra-labs-llc/claudius-runner-bin/releases/download/v0.5.2/claudius-runner-0.5.2-aarch64-apple-darwin.tar.gz"
  sha256 "79f7c623e40ec454e474a2345e26be4a156b5c589df45baa4667f43448206e3c"
  license :cannot_represent

  depends_on arch: :arm64
  # src/machine.rs's MIN_MACOS (27): the runner refuses an older macOS anyway.
  depends_on macos: :golden_gate
  depends_on "openai/tools/softnet"
  depends_on "openai/tools/tart"

  def install
    bin.install "claudius-runner"
  end

  def caveats
    <<~EOS
      Start it with your Claudius's address (Settings → Machines → Add this machine shows it):
        claudius-runner --url https://<your claudius>
      The first start sets up a macOS VM (about 35 GB to download), then asks for a code.
    EOS
  end

  test do
    assert_match "claudius-runner", shell_output("#{bin}/claudius-runner help")
  end
end
