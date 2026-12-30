class Hexrex < Formula
  desc "Theme manager for the Rex terminal"
  homepage "https://github.com/d-daemon/hexrex"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/d-daemon/hexrex/releases/download/v0.1.0/hexrex_darwin_arm64.tar.gz"
    sha256 "8a51620dd1906973c7487940192bc708d832450867c16c8e442f20ce46406697"
  end
  on_intel do
    url "https://github.com/d-daemon/hexrex/releases/download/v0.1.0/hexrex_darwin_amd64.tar.gz"
    sha256 "12bbbd9bbba46805d03d1957786dc1748d1d53d0a2b6c52fe96f826e80bb38c6"
  end

  def install
    bin.install "hexrex"
    pkgshare.install "lua", "licenses", "THEMES.md"
  end

  def caveats
    <<~EOS
      To add HexRex to Rex:
        hexrex setup
      Before uninstalling it, run:
        hexrex uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hexrex version")
  end
end
