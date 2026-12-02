class Dimvexa < Formula
  desc "Unit conversion with exact factors and loud failures"
  homepage "https://github.com/welworx/dimvexa"
  version "0.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.12.0/dimvexa-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec2963004462c94b294ac986c95bff2e692645c18b9743a3a537b4362acf5a4b"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.12.0/dimvexa-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "30558babef5090a605bb2525a6376fbd409b3bbc9f9d6a4f3e0bd8cbf7340784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/welworx/dimvexa/releases/download/v0.12.0/dimvexa-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "990809de295629636919de8f26d001e29597a76eb3f4bc9f46e99890db59cc3d"
    end
    on_intel do
      url "https://github.com/welworx/dimvexa/releases/download/v0.12.0/dimvexa-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80bccc30aff38230a69e06d863919f43f637832b5026e1e24b2031ef6b88fd22"
    end
  end

  def install
    bin.install "dimvexa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dimvexa --version")
  end
end
