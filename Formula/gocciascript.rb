class Gocciascript < Formula
  desc "ECMAScript engine for embedding"
  homepage "https://gocciascript.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.21.0/gocciascript-0.21.0-macos-arm64.zip"
      sha256 "61b5a0f110f24f10bd349e0a6a0f52e15a989cf7742fbe0c7022734c105c99e9"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.21.0/gocciascript-0.21.0-macos-x64.zip"
      sha256 "adcea859c3d35acdf907584d4abe26588fc00d3fd7fff202fa4264f56005808a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.21.0/gocciascript-0.21.0-linux-arm64.tar.gz"
      sha256 "3fd7f8a1df904c7c7dfbc13c69a5c426e3229fc9ae72fbf6b2870004adcf531e"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.21.0/gocciascript-0.21.0-linux-x64.tar.gz"
      sha256 "0f20e33bd07adfabcebfc7afaf8157774319119954ef231a471c51f2b2c0d0bd"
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
    assert_equal "a dry run whose check fails", version.to_s
    output = pipe_output("#{bin}/GocciaRunner --print", "Goccia.version;\n")
    assert_match version.to_s, output
  end
end
