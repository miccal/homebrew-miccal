cask "m-texshop" do
  version "6.00"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version}/TeXShop-#{version}.zip"

  app "TeXShop.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/TeXShop.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end
