class UsageRelay < Formula
  desc "Publishes Claude Code and Codex usage for the AI·mana iPhone app"
  homepage "https://github.com/p4ranoic0/AI-mana"
  license "MIT"

  # The macOS tarball is a universal binary (arm64 and x86_64).
  on_macos do
    on_arm do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.4.0/usage-relay-1.4.0-macos-universal.tar.gz"
      sha256 "267df4ad8511b4a54f45cfa92de3f4fbabc4327b048d0b24ecb656da3d4f370a"
    end
    on_intel do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.4.0/usage-relay-1.4.0-macos-universal.tar.gz"
      sha256 "267df4ad8511b4a54f45cfa92de3f4fbabc4327b048d0b24ecb656da3d4f370a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.4.0/usage-relay-1.4.0-linux-x86_64.tar.gz"
      sha256 "11ba31ffd60bb30f4276f3a46bda5f0b97fafe78a437ba6185f7d80354ad56bf"
    end
    on_arm do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.4.0/usage-relay-1.4.0-linux-aarch64.tar.gz"
      sha256 "13d3b5dfbcbadfb1c81f46c4a46d7c96bd91a20ca16dd868fe1821b1239c90f8"
    end
  end

  def install
    bin.install "usage-relay"
  end

  def caveats
    <<~EOS
      Publish your usage to a synced folder and choose that file in AI·mana on iPhone or iPad:
        usage-relay run --output /path/to/synced/usage-relay.json
      On Linux the binary needs the system libcurl (Ubuntu: apt install libcurl4).
    EOS
  end

  test do
    assert_equal "usage-relay #{version}", shell_output("#{bin}/usage-relay --version").strip
  end
end
