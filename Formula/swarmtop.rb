class Swarmtop < Formula
  desc "Zero-config, provably offline async Rust btop for AI coding agents"
  homepage "https://github.com/jafreck/swarmtop#readme"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/jafreck/swarmtop/releases/download/v0.1.0/swarmtop-aarch64-apple-darwin.tar.xz"
    sha256 "5e60a90bd0cfcfdb603ad0801aaa3d0ad224127b7c7585fd828271ef70e9bbd5"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/jafreck/swarmtop/releases/download/v0.1.0/swarmtop-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "69ebb506c7293d7e5072c36507435a975c804ea23768e1b3677d73209e97f17e"
    elsif Hardware::CPU.arm?
      url "https://github.com/jafreck/swarmtop/releases/download/v0.1.0/swarmtop-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a12050ccdba0fbef61679b774f0327f314a69a367f4ac93203563d75eeaf3079"
    end
  end

  def install
    bin.install "swarmtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swarmtop --version")
  end
end
