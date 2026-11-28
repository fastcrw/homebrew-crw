class Crw < Formula
  desc "Web scraper built for AI agents — scrape any URL to markdown in one command"
  homepage "https://github.com/fastcrw/crw"
  version "0.49.3"
  license "AGPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-arm64.tar.gz"
      sha256 "74810cf2cfeef25a2e81f18e9bde458fecde0c0314bb8eb26fd3a7c49ae4afea"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-x64.tar.gz"
      sha256 "1f31f1bc46ad3ca3624c21bcc91086f8d6c42fd4d6814c271897c171aee9f986"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-arm64.tar.gz"
      sha256 "b1b8aa7f1c92cf675554cd86382a378b4b3d58e9344cafc1147333272acfd66e"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-x64.tar.gz"
      sha256 "13e6f6694ea526e8ebca87e4d20c347600d155a8bec7657d6b2f93443a8a49c4"
    end
  end

  def install
    bin.install "crw"
  end

  test do
    assert_match "crw", shell_output("#{bin}/crw --help")
  end
end
