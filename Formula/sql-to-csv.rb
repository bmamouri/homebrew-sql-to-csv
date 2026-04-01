class SqlToCsv < Formula
  desc "Fast, parallel SQL dump to PostgreSQL CSV/TSV converter"
  homepage "https://github.com/bmamouri/sql-to-csv"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v#{version}/sql-to-csv-aarch64-apple-darwin.tar.gz"
      sha256 "SHA256_ARM64_PLACEHOLDER"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v#{version}/sql-to-csv-x86_64-apple-darwin.tar.gz"
      sha256 "SHA256_X86_64_PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v#{version}/sql-to-csv-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "SHA256_LINUX_ARM64_PLACEHOLDER"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v#{version}/sql-to-csv-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "SHA256_LINUX_X86_64_PLACEHOLDER"
    end
  end

  def install
    bin.install "sql-to-csv"
  end

  test do
    assert_match "sql-to-csv", shell_output("#{bin}/sql-to-csv --version")
  end
end
