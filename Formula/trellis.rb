# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.1/trellis-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f9995e52a578ed5c70f6d281f3165e2bc9e4682a01b7053b6bab6dd21662da45"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.1/trellis-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "7fcd9085e70cc6042f073bd7ed6ebbba0df6aad17b82e69150b8be7dc792a560"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.1/trellis-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09d60b2b74dbbfc49350f9451206cbc914aa76e646b00163de7bb9e142809aca"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.1.1/trellis-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "442616aa6600a6a000418e082ec583780426f82804ccfe80c45644dbe482b09b"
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
