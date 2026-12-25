# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.5.0/trellis-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "4d3890335cebdb019280a8ece06c10549ab718b255e5d864c7a910f405e88c67"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.5.0/trellis-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a895779a36841379c651bb26b78acdebe89a5f775e41caeb988c9c14ae45edee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.5.0/trellis-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fb743a324335c56a6edf9fe3860e99f1dc3ae3051ae8b69841d20900ede64ed"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.5.0/trellis-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fb40503832aba465ceca221ed9345e42c2de841fcc704c38f7255cd15e13c2f"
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
      trellis from Rex, add the lines printed by "trellis rex-snippet" to
      ~/.config/rex/init.lua; see https://github.com/gAmUssA/trellis#open-trellis-from-rex
    TEXT
  end

  test do
    assert_match "trellis #{version}", shell_output("#{bin}/trellis --version")
    assert_path_exists pkgshare/"fake-agent.sh"
    assert_match "share/trellis/?.lua", shell_output("#{bin}/trellis rex-snippet")
  end
end
