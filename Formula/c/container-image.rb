class ContainerImage < Formula
  desc ""
  homepage "https://github.com/gridbugs/container-image"
  url "https://github.com/gridbugs/container-image/archive/refs/tags/2025-11-13.1.tar.gz"
  sha256 "3b4dd49769d1bd24a54e24b48eff0af6a5ee532695a20e47e41099989e2d0d3b"
  license ""

  depends_on "dune" => :build

  def install
    system "dune", "build", "@install", "--release", "--only-packages", "container-image"
    system "dune", "install", "--prefix=#{prefix}", "container-image"
  end

  test do
    # TODO
    system "true"
  end
end
