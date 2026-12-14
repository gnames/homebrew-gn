class Gnfinder < Formula
  desc 'Finds scientific names in texts, PDF files, MS Word documents etc.'
  homepage 'https://github.com/gnames/gnfinder'
  url 'https://github.com/gnames/gnfinder/archive/v1.5.0.tar.gz'
  sha256 '78ce4dda7a0e42c3245282bafba59ef92d710170d55bac8046221b0bc2e2426f'
  license 'MIT'

  depends_on 'go' => :build

  def install
    system 'go', 'build', '-o', *std_go_args, '.'
  end

  test do
    res = `echo "Bubo bubo" | #{bin}/gnfinder -f compact`
    assert_match(/"name":"Bubo bubo"/, res)
  end
end
