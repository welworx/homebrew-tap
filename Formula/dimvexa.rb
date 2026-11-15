class Dimvexa < Formula
  desc "Unit conversion with exact factors and loud failures"
  homepage "https://github.com/welworx/dimvexa"
  version "0.10.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.10.0/dimvexa-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4ef495b7509e4f3fee8fda823376f574a297276003eae2e61fc86a7f9132755"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.10.0/dimvexa-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "d9a24e16d62563fd9f0ed5ef9c4529e9b1cca7631e1592e36581f046003d4e90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.10.0/dimvexa-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af6e81b7f02b05da5f4bab415b0e57e858cc321a9f740f02778b28a41861c543"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.10.0/dimvexa-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87b5dbb98d81380b2be64f726f04da8aa6c3ae591ea4568b5b22e4758a2a3609"
    end
  end

  def install
    bin.install "dimvexa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dimvexa --version")
  end
end
