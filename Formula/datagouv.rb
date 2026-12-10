class Datagouv < Formula
  desc "CLI for data.gouv.fr"
  homepage "https://github.com/datagouv/datagouv-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/datagouv/datagouv-cli/releases/download/v0.4.4/datagouv-macos-arm64.tar.gz"
      sha256 "3201a32d42254974c3a26c562b963f3185dff2c1084bbd96d93e85cd7393c3de"
    else
      url "https://github.com/datagouv/datagouv-cli/releases/download/v0.4.4/datagouv-macos-amd64.tar.gz"
      sha256 "aa4fa1300fc1dfc20c6110780b5b46a47dc03575417c010a8c9987a77f878983"
    end
  end

  version "0.4.4"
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
