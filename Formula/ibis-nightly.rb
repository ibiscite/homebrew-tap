# Updated by the Ibis release workflow.
class IbisNightly < Formula
  desc "Cite from your reference library"
  homepage "https://ibiscite.org"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/ibiscite/ibis/releases/download/nightly/ibis-macOS-Apple-silicon.tar.gz"
      version "0.3.14-nightly.20261207183631"
      sha256 "c964ec52472cb4e3e5cf37945780f1ddf3cc27c53dbfcc34c788b6dde1035db0"
    end
  end

  conflicts_with "ibis", because: "both install the ibis command"

  def install
    bin.install "ibis"
  end

  test do
    assert_match "nightly", shell_output("#{bin}/ibis --version")
  end
end
