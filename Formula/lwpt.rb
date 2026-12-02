class Lwpt < Formula
  desc "Lightweight Pascal toolkit"
  homepage "https://github.com/frostney/lwpt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/0.10.1/lwpt-0.10.1-macos-arm64.tar.gz"
      sha256 "1bba9237dd73503985f5c98ea1b99a4bc68decc175e4927d078d69878c566d6e"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/0.10.1/lwpt-0.10.1-macos-x64.tar.gz"
      sha256 "044d5abbfc3564fe3b1a06ec9bf0643b9c00a16f574495af036ac1097d2dfad9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/0.10.1/lwpt-0.10.1-linux-arm64.tar.gz"
      sha256 "e1c17cd66da3f24e5677cca21685764d3fe802d77db45229528fe6dd5edb3e3e"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/0.10.1/lwpt-0.10.1-linux-x64.tar.gz"
      sha256 "0b8aae012fb77314c0e953c4f6419e23564b2c2273c061bf3a91f0ef95821c59"
    end
  end

  def install
    chmod 0755, "lwpt"
    bin.install "lwpt"
  end

  test do
    assert_match "lwpt #{version}", shell_output("#{bin}/lwpt --version")
    assert_match "Compile manifest build entries", shell_output("#{bin}/lwpt --help")
  end
end
