# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.0/trellis-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa0781ca4c4fca8962e54f91b438a98c2ffbbcf3243bd1396a0a9f978aa5097c"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.0/trellis-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "81a48e89e45bee57ffe968b2c23b5ec7a54c5c7e0a47cbaa584fd36a5722eef1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.0/trellis-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5924efa94652c4e9119ccf9d9d623cef900098d88117bf9b1e0c9db4d67b0d94"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.0/trellis-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a86c19f039e9edba07b1f9befb916ae61dd7d96588e71628f31c1b076ba30916"
    end
  end

  def install
    bin.install "bin/trellis"
    pkgshare.install Dir["share/trellis/*"]
  end

  def caveats
    <<~TEXT
      trellis reads projects through beans: brew install --cask hmans/beans/beans
      Starting agents needs Rex (https://www.superlogical.com/rex). To open
      trellis from Rex, load #{opt_pkgshare}/trellis.lua from your init.lua;
      see https://github.com/gAmUssA/trellis#open-trellis-from-rex
    TEXT
  end

  test do
    assert_match "trellis #{version}", shell_output("#{bin}/trellis --version")
    assert_path_exists pkgshare/"fake-agent.sh"
  end
end
