# Written by scripts/formula.sh in gAmUssA/trellis; edits here are replaced on release.
class Trellis < Formula
  desc "Terminal board for beans projects that starts and follows coding agents in Rex"
  homepage "https://github.com/gAmUssA/trellis"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.3.0/trellis-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "42a043768a01bbf5ee6b25c8267d32d1849b0833a22d8e071ecaa743863c70ad"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.3.0/trellis-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "51893eb010d3527829b6ac3396faad3e73e1fd0b6ce8df3e26b8c389298f6658"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.3.0/trellis-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c43510f42ed1563ee6fe471ce854dfdc50028f96feec9411375b4a64fd6786f1"
    end
    on_intel do
      url "https://github.com/gAmUssA/trellis/releases/download/v0.3.0/trellis-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6664766441440d4efecb335e5d2085646afb15082a4f3ea367eea3b04cc37e1e"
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
