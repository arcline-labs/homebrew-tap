cask "nosleep" do
  version :latest
  sha256 :no_check

  url "https://nosleepapp.com/downloads/NoSleep-Homebrew.zip"
  name "NoSleep"
  desc "Stay running with the lid closed and show the live screen on a phone"
  homepage "https://nosleepapp.com/"

  depends_on macos: :sonoma

  pkg "NoSleep.pkg"

  # The address always has the newest version, so there is no fixed checksum. Instead the package has to be
  # signed with NoSleep's update key, the same one the app checks before it updates itself.
  preflight_steps do
    run "/bin/bash",
        args:  ["-c",
                "ssh-keygen -Y verify -I nosleep -n nosleep.pkg -f <(echo \"$0\") -s NoSleep.pkg.sig < NoSleep.pkg",
                "nosleep ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDDtz8aUOBPbwvVIYXJAIamja9yyWy/zWuc2HlGGYHY0"],
        env:   { "PATH" => "/usr/bin:/bin" },
        chdir: "."
  end

  # No quit: it would also run on upgrades, and the Mac couldn't be reached afterwards. On an upgrade the
  # installer itself closes NoSleep and opens it again.
  uninstall signal:  ["TERM", "com.arcline.nosleep.host"],
            pkgutil: "com.arcline.nosleep.pkg"

  # The closed-lid setup is here and not above, because an upgrade would remove it.
  zap launchctl: "com.arcline.nosleep.watchdog",
      delete:    [
        "/etc/sudoers.d/nosleep",
        "/Library/LaunchDaemons/com.arcline.nosleep.watchdog.plist",
        "/Users/Shared/.nosleep-armed",
      ],
      trash:     [
        "~/Library/Application Support/NoSleep",
        "~/Library/Caches/com.arcline.nosleep.host",
        "~/Library/HTTPStorages/com.arcline.nosleep.host",
        "~/Library/Preferences/com.arcline.nosleep.host.plist",
      ]

  caveats <<~EOS
    Open NoSleep from Applications. Its setup window takes you through signing in and the permissions.
    This version is not notarized by Apple.
  EOS
end
