# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.2.0/trellis-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "a60f885e35729b497b8fed637303fdcdedd72da22d3229d64ce2ad5d8fcfce7c"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.2.0/trellis-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "19e1fc427312d51cd8b1b4163d8ff00793103eb856b81e6d3c0b60ab781663ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.2.0/trellis-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11d2401c76c3b60f4e5693b601600f0f0b0e6cdb27b84d6321fe29d4103acca5"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.2.0/trellis-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c79ba0043fd8da13518a690c25abcc5ce9e4bb5884a73fbd022973a899eddbd"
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
