describe 'victor/script' do
  subject { File.read 'spec/fixtures/dsl_script.rb' }

  it 'includes Victor and Victor::DSL' do
    expect(eval(subject)).to eq [Victor::SVG, Victor::SVG, true]
  end
end
