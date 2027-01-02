cask "m-annotate" do
  version "1.11.0"

  url "https://github.com/epilande/Annotate/releases/download/v#{version}/Annotate-#{version}.dmg"

  app "Annotate.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/Annotate.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
