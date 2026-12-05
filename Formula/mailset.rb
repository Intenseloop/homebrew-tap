# Generated code. Don't edit.
class Mailset < Formula
  desc "Real mailboxes for every address on your domains, from the terminal"
  homepage "https://mailset.app"
  version "0.6.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://cdn.mailset.app/download/cli/0.6.2/mailset-cli-darwin-arm64-0.6.2.tgz"
      sha256 "e83fbd9e79a3d0f266c82b8567e08ed49ee3783ec93b8a33a43bea4acab8dc90"
    end
    on_intel do
      url "https://cdn.mailset.app/download/cli/0.6.2/mailset-cli-darwin-x64-0.6.2.tgz"
      sha256 "f78a5ca0b0266f772955f94bb2537857d3997f69ee448ee2a7607637826ddc7c"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.mailset.app/download/cli/0.6.2/mailset-cli-linux-arm64-0.6.2.tgz"
      sha256 "9962b94d3fae79dba8f220d874fc64619e7f64d28fd37b5abf0a65c85f123b81"
    end
    on_intel do
      url "https://cdn.mailset.app/download/cli/0.6.2/mailset-cli-linux-x64-0.6.2.tgz"
      sha256 "f9249564828848807812ddd9982e642bf21af85bd849ac9809e57aeb763d5b79"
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
