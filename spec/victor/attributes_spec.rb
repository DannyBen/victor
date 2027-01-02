describe Victor::Attributes do
  it 'makes attributes accessible hash-style' do
    attrs = described_class.new hello: :world
    expect(attrs[:hello]).to eq :world
  end

  describe '#to_s' do
    it 'converts to xml attributes' do
      attrs = described_class.new duke: :nukem, vanilla: :ice
      expect(attrs.to_s).to eq 'duke="nukem" vanilla="ice"'
    end

    it 'escapes XML' do
      attrs = described_class.new href: '/speaker?needs=an&lifier', encode_me: '<>'
      expect(attrs.to_s).to eq 'href="/speaker?needs=an&amp;lifier" encode-me="&lt;&gt;"'
    end

    it 'converts nested attributes to style' do
      attrs = described_class.new dudes: { duke: :nukem, vanilla: :ice }
      expect(attrs.to_s).to eq 'dudes="duke:nukem; vanilla:ice"'
    end

    it 'escapes XML in nested attributes' do
      attrs = described_class.new style: { font_family: '"Open Sans"', encode_me: '<&>' }
      expect(attrs.to_s).to eq 'style="font-family:&quot;Open Sans&quot;; encode-me:&lt;&amp;&gt;"'
    end

    it 'converts array to space delimited string' do
      attrs = described_class.new points: [1, 2, 3, 4]
      expect(attrs.to_s).to eq 'points="1 2 3 4"'
    end

    it 'escapes XML in arrays' do
      attrs = described_class.new class: ['"quoted"', '<&>']
      expect(attrs.to_s).to eq 'class="&quot;quoted&quot; &lt;&amp;&gt;"'
    end

    it 'writes numbers as is' do
      attrs = described_class.new x: 1, stroke_width: 1.25, big: 1e20, neg: -0.0
      expect(attrs.to_s).to eq 'x="1" stroke-width="1.25" big="1.0e+20" neg="-0.0"'
    end

    it 'accepts string keys' do
      attrs = described_class.new 'data_raw' => 'value'
      expect(attrs.to_s).to eq 'data-raw="value"'
    end
  end

  describe '#to_style' do
    it 'converts to style compatible string' do
      attrs = described_class.new duke: :nukem, vanilla: :ice
      expect(attrs.to_style).to eq 'duke:nukem; vanilla:ice'
    end

    it 'converts underscores to dashes' do
      attrs = described_class.new heroes_of_the_storm: 10
      expect(attrs.to_style).to eq 'heroes-of-the-storm:10'
    end
  end

  describe '#[]' do
    it 'returns an attribute value' do
      attrs = described_class.new hello: :world
      expect(attrs[:hello]).to eq :world
    end
  end

  describe '#[]=' do
    it 'sets an attribute value' do
      attrs = described_class.new hello: :world
      attrs[:hello] = :overridden
      expect(attrs[:hello]).to eq :overridden
    end
  end
end
