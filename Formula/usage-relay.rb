class UsageRelay < Formula
  desc "Publishes Claude Code and Codex usage for the AI·mana iPhone app"
  homepage "https://github.com/p4ranoic0/AI-mana"
  license "MIT"

  # The macOS tarball is a universal binary (arm64 and x86_64).
  on_macos do
    on_arm do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.3.0/usage-relay-1.3.0-macos-universal.tar.gz"
      sha256 "9d1efa0f71085b99e79041e1527a9d9b2c5f2441ff8a77360521afb96fa3d645"
    end
    on_intel do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.3.0/usage-relay-1.3.0-macos-universal.tar.gz"
      sha256 "9d1efa0f71085b99e79041e1527a9d9b2c5f2441ff8a77360521afb96fa3d645"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.3.0/usage-relay-1.3.0-linux-x86_64.tar.gz"
      sha256 "8adde13c84d6f38173a2a76e657791daeabedb2742f107947d233e26c7fc67c2"
    end
    on_arm do
      url "https://github.com/p4ranoic0/AI-mana/releases/download/v1.3.0/usage-relay-1.3.0-linux-aarch64.tar.gz"
      sha256 "0e67bff375aade5991c0f923bec318a5da28df7d226b76ab31bea4d763bc6e4f"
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
