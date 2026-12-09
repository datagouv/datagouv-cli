class Datagouv < Formula
  desc "CLI for data.gouv.fr"
  homepage "https://github.com/datagouv/datagouv-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/datagouv/datagouv-cli/releases/download/v0.4.3/datagouv-macos-arm64.tar.gz"
      sha256 "c678371a28ac0c607c8adae0966d00e0b3c2bf7979f5d263e6a16114ad82a1c8"
    else
      url "https://github.com/datagouv/datagouv-cli/releases/download/v0.4.3/datagouv-macos-amd64.tar.gz"
      sha256 "30b81eccc3fd051da1c656aa739b40543d4a863639ca7d925ec31d9fc5697f8b"
    end
  end

  version "0.4.3"
  license "MIT"

  def install
    # Homebrew chdirs into the single top-level folder of the tarball, so the
    # bundle contents (datagouv + _internal) are at the build root.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"datagouv" => "datagouv"
  end

  test do
    assert_match "datagouv", shell_output("#{bin}/datagouv --help")
  end
end
