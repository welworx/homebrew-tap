class Dimvexa < Formula
  desc "Unit conversion with exact factors and loud failures"
  homepage "https://github.com/welworx/dimvexa"
  version "0.13.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.13.0/dimvexa-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "614718d7f4007917f735413a6dda2b57dbae3ce5633fac01b9c3aee8bd5fd1fe"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.13.0/dimvexa-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "78f70b0cc31899db6d7801d76648395105ec81feb8d2fc5a9051226d7ea81855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.13.0/dimvexa-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16f032b30314c2112993bd5eb1af25ddf7c6a260bcb5aa7cc41ab93063ee520b"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.13.0/dimvexa-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "78b486c88b7ce615baa569d730114531e399c12b139dd0b0b213123ac210125f"
    end
  end

  def install
    bin.install "dimvexa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dimvexa --version")
  end
end
