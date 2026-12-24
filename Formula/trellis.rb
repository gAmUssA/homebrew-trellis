# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.4.0/trellis-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "043e28cb753cc0174ef08361f99d3d0d5918be2d89828e958ebf47dca62af5b0"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.4.0/trellis-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "5c28598b7c734160e429a8133fae1b25434ad6a0e0df5a76a428bb2c8393fab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.4.0/trellis-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6359848687d216c872f563c35f42ebb6ef5f3e83e8f83868818cf078b0b2b91"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.4.0/trellis-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56a18bdd0132547edc639f67c9fe571f0a33610f1c042d81583ea2477fec9981"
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
