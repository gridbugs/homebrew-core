class Vpnkit < Formula
  desc "A toolkit for embedding VPN capabilities in your application"
  homepage "https://github.com/gridbugs/vpnkit"
  url "https://github.com/gridbugs/vpnkit/archive/refs/tags/2025-11-14.4.tar.gz"
  sha256 "38e905bdf5b62ddc42ac78a7c96c699ba16f1059c3599aa4131ceefc04dfdcb8"
  license "Apache-2.0"

  depends_on "dune" => :build

  def install
    ENV["DUNE_CONFIG__PKG_BUILD_PROGRESS"] = "enabled"
    system "dune", "build", "@install", "--release", "--only-packages", "vpnkit"
    system "dune", "install", "--prefix=#{prefix}", "vpnkit"
  end

  test do
    # TODO
    system "true"
  end
end
