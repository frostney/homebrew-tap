class Gocciascript < Formula
  desc "ECMAScript engine for embedding"
  homepage "https://gocciascript.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.1/gocciascript-0.24.1-macos-arm64.zip"
      sha256 "79f9ba0893523f3f8917e466cbf45912443139cc2c89ee35c43eb52b5317d9ea"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.1/gocciascript-0.24.1-macos-x64.zip"
      sha256 "d237b0360a8abbae0876a6eb23a2d1dbd4804bb62e84ae40e00baf83727c75d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.1/gocciascript-0.24.1-linux-arm64.tar.gz"
      sha256 "6798acf70f451bb35f7276c6d1b2267d4458a4cb8fc430d6f6db689b27021b98"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.1/gocciascript-0.24.1-linux-x64.tar.gz"
      sha256 "f55a2af6d1981b731eda723d9bf4d7d3c859ca1423a421e6c2c0dfa9d1455620"
    end
  end

  def install
    executables = %w[
      GocciaBenchmarkRunner
      GocciaBundler
      GocciaREPL
      GocciaRunner
      GocciaScriptLoaderBare
      GocciaTest262Runner
      GocciaTestRunner
    ]
    chmod 0755, executables
    bin.install executables
  end

  test do
    output = pipe_output("#{bin}/GocciaRunner --print", "Goccia.version;\n")
    assert_match version.to_s, output
  end
end
