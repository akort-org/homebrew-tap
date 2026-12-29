class AkortDesign < Formula
  desc "Headless UI design engine, compiler, linter, VCS toolkit, and Figma MCP server"
  homepage "https://github.com/akort-org/akort-design"
  license all_of: ["MIT", "OFL-1.1", "ISC"]

  on_macos do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.2.0/akort-design-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "45d0b50c204604a4532767a4dc9834a7c56da2f506d8b85254e9a7ef8988bd4c"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.2.0/akort-design-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a8825193d9db61d29723f3f1d71b08dcfcccf0b5eb8ce4922a8ec4c59ab0cbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.2.0/akort-design-v1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61ffeaf309de179a3663f9456ed8b0a419b9a144225116ef7ed91772921d16aa"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.2.0/akort-design-v1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e402c0bbd09faec46fd06d85e7ebeebd5c95e38270d8b4145a0c8df2baa1287"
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
