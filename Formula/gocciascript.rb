class Gocciascript < Formula
  desc "ECMAScript engine for embedding"
  homepage "https://gocciascript.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.23.0/gocciascript-0.23.0-macos-arm64.zip"
      sha256 "965af4015c99273b6dd705ed406d090a9b6436219ef4908bfe25d3df98026aae"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.23.0/gocciascript-0.23.0-macos-x64.zip"
      sha256 "a8706f31dbe3d9ca360f4aec6d56636bee75967957b57a9c02da0ab56baab0b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.23.0/gocciascript-0.23.0-linux-arm64.tar.gz"
      sha256 "34496fba880e6e76dd844830a63041ce77832d9d27f558a05be4194f550e14cd"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.23.0/gocciascript-0.23.0-linux-x64.tar.gz"
      sha256 "0ce9a2cbcfdd36db6a5e1bed3a96ee9c16a5ffda5fc7be2eb9bb30759d7e4728"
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
