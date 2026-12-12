class Crw < Formula
  desc "Web scraper built for AI agents — scrape any URL to markdown in one command"
  homepage "https://github.com/fastcrw/crw"
  version "0.55.3"
  license "AGPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-arm64.tar.gz"
      sha256 "8745b9b7dadfca49f99dedd90bd1dde5db984b4a16a02af96c6961c786f1412b"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-x64.tar.gz"
      sha256 "f7871f4fdfa838708634fdd6fde032a80065dcbbf2bc11d28f6f48c5d7f5b00d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-arm64.tar.gz"
      sha256 "4e8ea9108b350d7d3564044006a257bdb51d5489026fbd7dcfbe9b0f6bda4108"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-x64.tar.gz"
      sha256 "9c6792aabd8ab7d88fdaf1aa765db2fd04f76c8044266f190d9f771bab799b3b"
    end
  end

  def install
    bin.install "crw"
  end

  test do
    assert_match "crw", shell_output("#{bin}/crw --help")
  end
end
