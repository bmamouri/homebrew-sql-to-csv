class SqlToCsv < Formula
  desc "Fast, parallel SQL dump to PostgreSQL CSV/TSV converter"
  homepage "https://github.com/bmamouri/sql-to-csv"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-aarch64-apple-darwin.tar.gz"
      sha256 "685adf45d60a466c9f74cbdf51c2a172d97982e21110a8453b4f641f21ed352b"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-x86_64-apple-darwin.tar.gz"
      sha256 "af555cb8d00ea52960556782009e7d93a294e55a6d19ff0680ab6711a328d69d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f5296c76465e2b7db13ba900e44748a2c2e709583cb74bc5d7e18bbecf86faa"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fab5e3634fc1ca5385851d051d48c42adf16b3d596574f05ac894c838bf6aa16"
    end
  end

  def install
    bin.install "sql-to-csv"
  end

  test do
    assert_match "sql-to-csv", shell_output("#{bin}/sql-to-csv --version")
  end
end
