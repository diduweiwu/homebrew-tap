cask "mcpilot" do
  version "0.2.16"
  sha256 "599cd224ad4b7127b667ec53a0a115bf7f6308471508e81643db27f2407a5bd9"

  url "https://github.com/diduweiwu/mcp-polit/releases/download/v#{version}/MCPilot_#{version}_universal.dmg"
  name "MCPilot"
  desc "Local MCP (Model Context Protocol) Inspector desktop client"
  homepage "https://github.com/diduweiwu/mcp-polit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "MCPilot.app"

  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MCPilot.app"],
          must_succeed: false,
          print_stderr: false
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args:         ["-dr", "com.apple.quarantine", "#{appdir}/MCPilot.app"],
                     must_succeed: false,
                     print_stderr: false
    end
  end

  zap trash: [
    "~/Library/Application Support/com.mcpilot.app",
    "~/Library/Caches/com.mcpilot.app",
    "~/Library/Preferences/com.mcpilot.app.plist",
    "~/Library/Saved Application State/com.mcpilot.app.savedState",
    "~/Library/WebKit/com.mcpilot.app",
  ]
end
