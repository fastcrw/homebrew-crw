class Crw < Formula
  desc "Web scraper built for AI agents — scrape any URL to markdown in one command"
  homepage "https://github.com/fastcrw/crw"
  version "0.61.3"
  license "AGPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-arm64.tar.gz"
      sha256 "5f9c8fb4e0ea1e66ea116e9b227f46faa8d9f4ef5cfe779bc8e141063859f33b"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-darwin-x64.tar.gz"
      sha256 "1aeda18f5c481e4a197a5221e362d9c7e0a6770c56e37bbcc044d278bd2d82de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-arm64.tar.gz"
      sha256 "65f4a8859a0d10e5e2319b025413cfcf062e9b912a8d2e133b6b6e600bf5317c"
    end
    on_intel do
      url "https://github.com/fastcrw/crw/releases/download/v#{version}/crw-linux-x64.tar.gz"
      sha256 "bd1226e0aa07759fa6246287f5d37b5c74e7f6fef5fbf906368e6ddab818295f"
    end
  end

  def install
    bin.install "crw"
  end

  test do
    assert_match "crw", shell_output("#{bin}/crw --help")
  end
end
