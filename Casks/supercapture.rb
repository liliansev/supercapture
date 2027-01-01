# frozen_string_literal: true

cask "supercapture" do
  version "1.8.0"
  sha256 "c62de2f95e12beb2f15ddfde08860713b0f3865840e43f0c8b9d683b5c00d507"

  url "https://github.com/liliansev/supercapture/releases/download/v#{version}/SuperCapture.dmg"
  name "SuperCapture"
  desc "Capture, annotate, and style screenshots"
  homepage "https://github.com/liliansev/supercapture"

  depends_on macos: :tahoe

  app "SuperCapture.app"

  # The bundle identifier stays unchanged to preserve the app container.
  uninstall quit: "fr.liliansevoumian.declic"

  caveats <<~EOS
    SuperCapture is not notarized by Apple. If macOS blocks the first launch,
    verify the download, then use System Settings > Privacy & Security >
    Open Anyway. Allow Screen Recording when you take your first screenshot.

    It works in full for 7 days. "Activer SuperCapture" in the app then opens
    the site where you choose your price, 0 EUR included.
  EOS
end
