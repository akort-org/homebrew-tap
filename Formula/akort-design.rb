class AkortDesign < Formula
  desc "Headless UI design engine, compiler, linter, VCS toolkit, and Figma MCP server"
  homepage "https://github.com/akort-org/akort-design"
  license all_of: ["MIT", "OFL-1.1", "ISC"]

  on_macos do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.3.0/akort-design-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "45a88c6865b4e032a527c6e51d7a2727941b364b56db8e5bed5beb70138693a4"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.3.0/akort-design-v1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "948507ef72db19bbe29357b07d6032e61030829b6b17d87e2bc7f24fd6f44aa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.3.0/akort-design-v1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dbaafe9930e8b9da2bd278c5d5821d3c6ca6ab898a1ba8eab117f3aa63d950f"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.3.0/akort-design-v1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "327ffcd2e6638e3cf9e4e49059edfd0526400b07e2dfb8b27cd09e475adfb173"
    end
  end

  def install
    bin.install "akort-design"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "licenses"
  end

  test do
    assert_match "akort-design #{version}", shell_output("#{bin}/akort-design --version")
  end
end
