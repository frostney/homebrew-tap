class Lwpt < Formula
  desc "Lightweight Pascal toolkit"
  homepage "https://github.com/frostney/lwpt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.1.0/lwpt-1.1.0-macos-arm64.tar.gz"
      sha256 "d216d8564377489080f4d7517f286fe9f1741bd97421c080823ec78a86544389"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.1.0/lwpt-1.1.0-macos-x64.tar.gz"
      sha256 "c4e31647acf4e719786f47ec0480ee5ac71ae074b56f6a56ecf6181893e149bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.1.0/lwpt-1.1.0-linux-arm64.tar.gz"
      sha256 "e6f7bb9415d66248df598febeac9c38aa9830c9acc8e3686c9349dc15e7f5977"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.1.0/lwpt-1.1.0-linux-x64.tar.gz"
      sha256 "50dab813d7b47c828ae34496f39f16af32659db388eefd4f22e553bf660d0ce4"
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
