class AkortDesign < Formula
  desc "Headless UI design engine, compiler, linter, VCS toolkit, and Figma MCP server"
  homepage "https://github.com/akort-org/akort-design"
  license all_of: ["MIT", "OFL-1.1", "ISC"]

  on_macos do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.5.0/akort-design-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "14306a1cf636d215401c5a442032ebe25f4ab37110f6952ff7a3f2ee342b0296"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.5.0/akort-design-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "4aea94c5384e8f0a4fd776bfa73befbe64a4168f68c2adfeb7043174791bedaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/akort-org/akort-design/releases/download/v1.5.0/akort-design-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db39487cecd527c8b9399121b42c4277acd06dab57214304e15bb5a4791784aa"
    end

    on_intel do
      url "https://github.com/akort-org/akort-design/releases/download/v1.5.0/akort-design-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4973068a602a167141d48e8ef6e20ff812be5a8e53ad485b3af73a93e79e7824"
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
