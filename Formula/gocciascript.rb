class Gocciascript < Formula
  desc "ECMAScript engine for embedding"
  homepage "https://gocciascript.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.22.0/gocciascript-0.22.0-macos-arm64.zip"
      sha256 "3a365cd3e4b1451cf09e90cbbd06ce35429660c850e37f8a9c92557dcfb2ad8e"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.22.0/gocciascript-0.22.0-macos-x64.zip"
      sha256 "f71a45738a12088224eed59d15cd6a1afc44d63825618e5d8fdd20a3e871d317"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/frostney/GocciaScript/releases/download/0.22.0/gocciascript-0.22.0-linux-arm64.tar.gz"
      sha256 "7cd14a2bd8d6e4df7f56274cc911fe94964b0d0a2b7920bfdf991fefc58e983f"
    end

    on_intel do
      url "https://github.com/frostney/GocciaScript/releases/download/0.22.0/gocciascript-0.22.0-linux-x64.tar.gz"
      sha256 "29d3eaad460abcff619a2a08cb39ce7b4c0d7766c346a2e6d6ca63b9e15f288b"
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
