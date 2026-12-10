class Luacad < Formula
  desc "Parametric CAD modeling with Lua"
  homepage "https://luacad.ad-si.com"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ad-si/LuaCAD/releases/download/v1.3.0/luacad-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b4af74826cec651bb310cea690c4bb21c63ed280bb0640a6ae0407fadf310877"
    end
    on_intel do
      url "https://github.com/ad-si/LuaCAD/releases/download/v1.3.0/luacad-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a04e925663e44e92ddefe50811fca60a28bb383306c66e137a90fb2e1eac00c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ad-si/LuaCAD/releases/download/v1.3.0/luacad-1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "952d3354bd88efa35b0ad951c5fe3bc5870641f3472b6f44489971b6677924a8"
    end
    on_intel do
      url "https://github.com/ad-si/LuaCAD/releases/download/v1.3.0/luacad-1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "929b9d1d2d0ad759af439f53e25c039e9319df6aad3b46a2e08f14e37e1dfd32"
    end
  end

  def install
    bin.install "luacad", "luacad-studio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/luacad --version")

    (testpath/"model.lua").write "render(cube { size = { 10, 10, 10 } })\n"
    system bin/"luacad", "convert", "model.lua", "model.stl"
    assert_path_exists testpath/"model.stl"
  end
end
