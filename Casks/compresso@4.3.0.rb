# AUTO-GENERATED FILE. DO NOT EDIT!
cask "compresso@4.3.0" do
  version "4.3.0"

  on_arm do
    url "https://github.com/codeforreal1/compressO/releases/download/#{version}/CompressO_#{version}_aarch64.dmg"
    sha256 "9c18b9e49ad637fb95cc06ccfc7fa6886dde899a9cd99a4b0d4c5ad71f8e5b34"
  end

  on_intel do
    url "https://github.com/codeforreal1/compressO/releases/download/#{version}/CompressO_#{version}_x64.dmg"
    sha256 "ace0190ecf593aee8a8aa8ee799720f7c459ef6818bd8e63723e70eeae0d032a"
  end

  name "CompressO"
  desc "Compress any video/image into a tiny size"
  homepage "https://github.com/codeforreal1/compressO"

  depends_on macos: :ventura # macOS 13 or newer

  # Clears the quarantine flag macOS adds to downloaded apps
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/CompressO.app"],
        must_succeed:   false,
        writable_paths: ["CompressO.app"],
        writable_base:  :appdir
  end

  app "CompressO.app"
  # The command line tool (4.1.0 and later), as `compresso`; inside the app it is `compresso-cli`,
  # as `compresso` would clash with the app's `compressO` on a case-insensitive disk
  binary "#{appdir}/CompressO.app/Contents/MacOS/compresso-cli", target: "compresso"

  zap trash: [
    "~/Library/Application Support/com.compresso.app",
    "~/Library/Caches/com.compresso.app",
    "~/Library/Preferences/com.compresso.app.plist",
    "~/Library/Saved Application State/com.compresso.app.savedState",
  ]
end
