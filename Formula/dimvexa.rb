class Dimvexa < Formula
  desc "Unit conversion with exact factors and loud failures"
  homepage "https://github.com/welworx/dimvexa"
  version "0.11.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.11.1/dimvexa-0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "f028087ec5c8bb854db3b96afefbea6b0b59d83af8d9bb2cf23fbf9fcba43343"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.11.1/dimvexa-0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "ae320cd4eb53dbbc66974642b6cf3cf961a1160b1e1d6fb9d596ee0a929a5acf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.11.1/dimvexa-0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12d6e7e6966e45c68cac8bc08a8ed9a53fcf20501ea5af6ab2d3faa08f9aa9d9"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.11.1/dimvexa-0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95145a9493b8b9607d4aeed286b6cdec0915a2072bc417f2e33d2064620f46d1"
    end
  end

  def install
    bin.install "dimvexa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dimvexa --version")
  end
end
