class Lwpt < Formula
  desc "Lightweight Pascal toolkit"
  homepage "https://github.com/frostney/lwpt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.0.0/lwpt-1.0.0-macos-arm64.tar.gz"
      sha256 "cc25170112495bafcbfbac1fcaec2a7b331d0ae3430b2a1108824c230ce1c366"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.0.0/lwpt-1.0.0-macos-x64.tar.gz"
      sha256 "a74ddb3be825f5c252cbab9c79a7619126627873865d1995b102177b2732b2a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/lwpt/releases/download/1.0.0/lwpt-1.0.0-linux-arm64.tar.gz"
      sha256 "c11e8af75be8f0de783337bfa6b5f03239efe528d39767c7e39e13441a87ae08"
    end

    on_intel do
      url "https://github.com/frostney/lwpt/releases/download/1.0.0/lwpt-1.0.0-linux-x64.tar.gz"
      sha256 "541f71e67a31984e8b7e91e20c32f9b7cbd20ebfff387e7527b1d82f073d7037"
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
