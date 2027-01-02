class Lwpt < Formula
  desc "Lightweight Pascal toolkit"
  homepage "https://github.com/frostney/lwpt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.2.0/lwpt-1.2.0-macos-arm64.tar.gz"
      sha256 "18c39cc777127841340e6ce9256069e4b91f458355a1edbabf339d82dd93a7a8"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.2.0/lwpt-1.2.0-macos-x64.tar.gz"
      sha256 "d8981c67b4696f5f6cebaae8db7178d452b824d3c850a256d133aaf905f67f0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.2.0/lwpt-1.2.0-linux-arm64.tar.gz"
      sha256 "cd9d1169937d36c1ca1b1527dbe867b46fbe94fbaf82f03f31965fc6dce08d3a"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.2.0/lwpt-1.2.0-linux-x64.tar.gz"
      sha256 "ddc892ff0f53c11c8bc634c155ede0ff83ae158ab8466d209534720267d39c9b"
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
