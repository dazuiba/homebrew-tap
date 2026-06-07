class DsCli < Formula
  desc "Claude Code CLI proxy — dispatch coding tasks to configurable AI backends"
  homepage "https://github.com/dazuiba/ds-cli"
  url "https://github.com/dazuiba/ds-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "62639a6d5048a6a2e4744e44b888b1c67f2ba0a9b10546d072c5844730ec8e45"
  license "MIT"

  depends_on "uv"

  def install
    # Install all project files to libexec
    libexec.install Dir["*"]

    # Create the bin wrapper: runs through uv to satisfy PEP 723 deps
    (bin/"ds-cli").write <<~EOS
      #!/bin/bash
      exec "#{Formula["uv"].opt_bin}/uv" run --script "#{libexec}/ds-cli" "$@"
    EOS
  end

  def post_install
    # First-time setup hint (printed after install)
    ohai "ds-cli installed to #{libexec}"
  end

  def caveats
    <<~EOS
      First-time setup:
        1. Run:  ds-cli install
           This creates ~/.ds-cli/config.yaml and integrates with
           Claude Code (SKILL.md) and Codex (ds-agent.toml).

        2. Edit ~/.ds-cli/config.yaml and replace <YOUR_TOKEN> with your
           DeepSeek API token:
             backends:
               default:
                 env:
                   ANTHROPIC_AUTH_TOKEN: "sk-your-token"

      Updating:
        brew upgrade dazuiba/tap/ds-cli

      Uninstalling:
        brew remove dazuiba/tap/ds-cli
        # Config and run history are NOT removed — clean up manually:
        #   rm -rf ~/.ds-cli
        #   rm -f ~/.codex/agents/ds-agent.toml
        #   rm -f ~/.claude/skills/ds-cli/SKILL.md
    EOS
  end
end
