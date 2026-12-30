class Gocciascript < Formula
  desc "ECMAScript engine for embedding"
  homepage "https://gocciascript.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.0/gocciascript-0.24.0-macos-arm64.zip"
      sha256 "c593939446ee24ba9caf4f9baaae7c296ddfcd53c2d515a3209377e531a454e7"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.0/gocciascript-0.24.0-macos-x64.zip"
      sha256 "1e647d5535aa44d327d01c44eb29fdea9e984a89ad2fd94011d260e5b1bad019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.0/gocciascript-0.24.0-linux-arm64.tar.gz"
      sha256 "8002240081e8b1f499caf5246256698c9078edcff7178ce8b2a6b5cc0ea32d46"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.24.0/gocciascript-0.24.0-linux-x64.tar.gz"
      sha256 "fd4a713c5e6586f01e6f6d90ab9c8c0fe2f52e76413d40dfcb02c13222ba5756"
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
