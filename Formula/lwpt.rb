class Lwpt < Formula
  desc "Lightweight Pascal toolkit"
  homepage "https://github.com/frostney/lwpt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/0.12.1/lwpt-0.12.1-macos-arm64.tar.gz"
      sha256 "18a58c0d9ba28409c6a80ce39f4660994e4544acd9cf218b14120d8f431bd44b"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/0.12.1/lwpt-0.12.1-macos-x64.tar.gz"
      sha256 "922f9073701f3866435fa8d95a3e1e62b2b2dc59a592d41e74780160f660ab2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/0.12.1/lwpt-0.12.1-linux-arm64.tar.gz"
      sha256 "828aad1329290fd5ba96e17292a26cee9a64b7ee2daee727c367b0158aba553f"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/0.12.1/lwpt-0.12.1-linux-x64.tar.gz"
      sha256 "0b693ac1ff7707204b8d1ec76b70b7a809d881a81cf4e39850c6a43620b5409b"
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
