# Generated code. Don't edit.
class Mailset < Formula
  desc "Real mailboxes for every address on your domains, from the terminal"
  homepage "https://mailset.app"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://cdn.mailset.app/download/cli/0.6.1/mailset-cli-darwin-arm64-0.6.1.tgz"
      sha256 "1b6844598932f9df445e57e49bf29162bf98ba396671bfcc1cc58b6ebb0376b4"
    end
    on_intel do
      url "https://cdn.mailset.app/download/cli/0.6.1/mailset-cli-darwin-x64-0.6.1.tgz"
      sha256 "c2579bb86374099dfdf2b6c0607f5a2f258935f1f7218cc332528f5bee525c62"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.mailset.app/download/cli/0.6.1/mailset-cli-linux-arm64-0.6.1.tgz"
      sha256 "bc3e00b02c5158285a826b3be2ebe9c102806904b13fef4f6a878777364f805f"
    end
    on_intel do
      url "https://cdn.mailset.app/download/cli/0.6.1/mailset-cli-linux-x64-0.6.1.tgz"
      sha256 "9eae279ce9210fcdf812a0b016f869e60c541ed9da730ab51cb5da12c2399cf7"
    end
  end

  def install
    libexec.install Dir["bin/*"]
    bin.install_symlink libexec/"mailset"
  end

  def caveats
    <<~EOS
      Sign in with your passkey. It also offers your agents the Mailset skill:
        mailset login
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailset --version")
  end
end
