class SqlToCsv < Formula
  desc "Fast, parallel SQL dump to PostgreSQL CSV/TSV converter"
  homepage "https://github.com/bmamouri/sql-to-csv"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-aarch64-apple-darwin.tar.gz"
      sha256 "c65e768f97c3daf84a71cb5a943b02d9125d8736286c2373f73f6bc920da0aaa"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-x86_64-apple-darwin.tar.gz"
      sha256 "4281a8bf205bc967cb30e54f13d88fcc54366c39bc6974672e545d736d0b74e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f573f4a010679a2eae394f1290c3aa23edc7a191209dd0612708f1ae5db310bf"
    else
      url "https://github.com/bmamouri/sql-to-csv/releases/download/v0.1.0/sql-to-csv-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cec841bb2fa951d43c8b3a3a54bff0ce49b989b5ec4a600a43f4480075e5ce6f"
    end
  end

  def install
    bin.install "sql-to-csv"
  end

  test do
    assert_match "sql-to-csv", shell_output("#{bin}/sql-to-csv --version")
  end
end
