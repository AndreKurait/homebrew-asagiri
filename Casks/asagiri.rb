cask "asagiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.17"
  sha256 arm:   "b8c840249ca240b1b434b7502302f0d8d919b1780d4ff045425807b69014d3f2",
         intel: "5f2afbd29b2209081de8d06b9abfab0ecf2c17bab0b770231b81427f8a94d80c"

  url "https://github.com/AndreKurait/asagiri/releases/download/v#{version}/Asagiri-#{version}-#{arch}.dmg"
  name "Asagiri"
  desc "Container engine with Docker CLI, Compose, and Buildx"
  homepage "https://andrekurait.github.io/asagiri/"

  depends_on macos: :sonoma

  app "Asagiri.app"

  uninstall quit: "dev.asagiri.app"

  caveats <<~EOS
    Open Asagiri from Applications to complete setup.
    Current builds are not notarized by Apple. If macOS asks for approval,
    use System Settings > Privacy & Security > Open Anyway.
    Uninstalling the app preserves your container data.
  EOS
end
