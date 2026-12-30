class AkortDesign < Formula
  desc "Headless UI design engine, compiler, linter, VCS toolkit, and Figma MCP server"
  homepage "https://github.com/akort-org/akort-design"
  license all_of: ["MIT", "OFL-1.1", "ISC"]

  on_macos do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.4.0/akort-design-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "003548bed4f06518f4c05fa520a13ba07a7d3911724336051c5cc485c3ac4780"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.4.0/akort-design-v1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d393f474965298879b0aece6e80cc21c7a3fde50a114d70b980315e55ff4fc78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.4.0/akort-design-v1.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22b8315ab06fec4e9e19aa6342d2e8f639f8f2f9f4175af22475bb47c48818ec"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.4.0/akort-design-v1.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffcd44f083698baf92f9a9ead5fea46ef877f59e660fdff1d374e77d7c498c37"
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
