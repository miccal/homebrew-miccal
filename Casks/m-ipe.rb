cask "m-ipe" do
  version "7.3.1"

  url "https://github.com/otfried/ipe/releases/download/#{version}/ipe-#{version}-mac-arm.dmg"

  livecheck do
    cask "ipe"
  end

  app "Ipe.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/Ipe.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
