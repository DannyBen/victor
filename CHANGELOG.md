Changelog
========================================

v0.5.1 - 2026-12-31
----------------------------------------

- Drop support for Ruby 3.0 [`a456333`](https://github.com/DannyBen/victor/commit/a456333)
- Drop support for Ruby < 3.3 [`caee69f`](https://github.com/DannyBen/victor/commit/caee69f)
- Compare [`v0.5.0..v0.5.1`](https://github.com/dannyben/victor/compare/v0.5.0..v0.5.1)


v0.5.0 - 2024-08-29
----------------------------------------

- Add Victor::Component for component-driven SVG composition [`2786ae2`](https://github.com/DannyBen/victor/commit/2786ae2)
- Remove xlink from svg tag [`440ff61`](https://github.com/DannyBen/victor/commit/440ff61)
- Add `SVG#embed` as an alias to `SVG#append` [`79940d6`](https://github.com/DannyBen/victor/commit/79940d6)
- Add `SVG#tag` as the preferred alias to `SVG#element` [`dff5399`](https://github.com/DannyBen/victor/commit/dff5399)
- Update logo and documentation [`ae17bd5`](https://github.com/DannyBen/victor/commit/ae17bd5)
- Compare [`v0.4.0..v0.5.0`](https://github.com/dannyben/victor/compare/v0.4.0..v0.5.0)


v0.4.0 - 2024-08-25
----------------------------------------

- Drop support for Ruby 2.x [`245c8cc`](https://github.com/DannyBen/victor/commit/245c8cc)
- Remove XML doctype, CDATA, and `type=text/css` from `<style>` [`b440aec`](https://github.com/DannyBen/victor/commit/b440aec)
- Allow Victor::SVG to be marshaled [`6bdc751`](https://github.com/DannyBen/victor/commit/6bdc751)
- Compare [`v0.3.4..v0.4.0`](https://github.com/dannyben/victor/compare/v0.3.4..v0.4.0)


<!-- break v0.3.4 -->
v0.3.4 - 2022-06-30
----------------------------------------

- Refactor SVGBase with a new Element class
- Rollback SVGBase#element refactor
- Drop support for Ruby < 2.6
- Add glue option to allow creating SVGs without newlines between elements


v0.3.3 - 2021-05-15
----------------------------------------

- Improve CSS accessors


## [v0.3.2](https://github.com/DannyBen/victor/tree/v0.3.2) (2020-05-14)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.3.1...v0.3.2)

**Closed issues:**

- Should the template argument be moved to \#render and \#save? [\#50](https://github.com/DannyBen/victor/issues/50)

**Merged pull requests:**

- Allow providing template in \#render and \#save [\#51](https://github.com/DannyBen/victor/pull/51) ([DannyBen](https://github.com/DannyBen))

## [v0.3.1](https://github.com/DannyBen/victor/tree/v0.3.1) (2020-05-05)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.3.0...v0.3.1)

**Closed issues:**

- Conversion utility [\#46](https://github.com/DannyBen/victor/issues/46)

**Merged pull requests:**

- Add block support to SVG.new [\#49](https://github.com/DannyBen/victor/pull/49) ([DannyBen](https://github.com/DannyBen))

## [v0.3.0](https://github.com/DannyBen/victor/tree/v0.3.0) (2020-04-29)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.3.0.rc1...v0.3.0)

## [v0.3.0.rc1](https://github.com/DannyBen/victor/tree/v0.3.0.rc1) (2020-04-29)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.8...v0.3.0.rc1)

**Closed issues:**

- The 'use' element outputs 'xlink-href='，should it be xlink:href=? [\#45](https://github.com/DannyBen/victor/issues/45)

**Merged pull requests:**

- Allow setting attributues after initialization [\#48](https://github.com/DannyBen/victor/pull/48) ([DannyBen](https://github.com/DannyBen))
- Test with GitHub Actions [\#44](https://github.com/DannyBen/victor/pull/44) ([DannyBen](https://github.com/DannyBen))
- Configure better code hub [\#43](https://github.com/DannyBen/victor/pull/43) ([DannyBen](https://github.com/DannyBen))
- Test with Ruby 2.7 [\#42](https://github.com/DannyBen/victor/pull/42) ([DannyBen](https://github.com/DannyBen))
- Add support and contribution info [\#41](https://github.com/DannyBen/victor/pull/41) ([DannyBen](https://github.com/DannyBen))
- Add link to "victor-opal" on README [\#40](https://github.com/DannyBen/victor/pull/40) ([kuboon](https://github.com/kuboon))

## [v0.2.8](https://github.com/DannyBen/victor/tree/v0.2.8) (2019-07-12)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.7...v0.2.8)

**Closed issues:**

- XML escaping [\#37](https://github.com/DannyBen/victor/issues/37)

**Merged pull requests:**

- Allow raw \(unencoded\) text [\#39](https://github.com/DannyBen/victor/pull/39) ([DannyBen](https://github.com/DannyBen))

## [v0.2.7](https://github.com/DannyBen/victor/tree/v0.2.7) (2019-06-21)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.6...v0.2.7)

**Merged pull requests:**

- Add XML Escaping [\#38](https://github.com/DannyBen/victor/pull/38) ([DannyBen](https://github.com/DannyBen))

## [v0.2.6](https://github.com/DannyBen/victor/tree/v0.2.6) (2019-06-02)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.5...v0.2.6)

**Closed issues:**

- Is it possible to nest tspan elements inside text elements? [\#35](https://github.com/DannyBen/victor/issues/35)

**Merged pull requests:**

- Allow tagless elements [\#36](https://github.com/DannyBen/victor/pull/36) ([DannyBen](https://github.com/DannyBen))

## [v0.2.5](https://github.com/DannyBen/victor/tree/v0.2.5) (2019-05-27)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.4...v0.2.5)

**Merged pull requests:**

- Fix html template and add minimal template [\#34](https://github.com/DannyBen/victor/pull/34) ([DannyBen](https://github.com/DannyBen))
- Test with ruby 2.6 [\#33](https://github.com/DannyBen/victor/pull/33) ([DannyBen](https://github.com/DannyBen))

## [v0.2.4](https://github.com/DannyBen/victor/tree/v0.2.4) (2018-12-15)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.3...v0.2.4)

**Closed issues:**

- Support for nested SVGs [\#29](https://github.com/DannyBen/victor/issues/29)

**Merged pull requests:**

- Remove style tags from output if css is empty [\#32](https://github.com/DannyBen/victor/pull/32) ([DannyBen](https://github.com/DannyBen))
- Allow inheriting without method\_missing [\#31](https://github.com/DannyBen/victor/pull/31) ([DannyBen](https://github.com/DannyBen))
- Add Rails example [\#30](https://github.com/DannyBen/victor/pull/30) ([DannyBen](https://github.com/DannyBen))

## [v0.2.3](https://github.com/DannyBen/victor/tree/v0.2.3) (2018-08-02)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.2...v0.2.3)

**Implemented enhancements:**

- generate single elements to append on svg [\#26](https://github.com/DannyBen/victor/issues/26)

**Merged pull requests:**

- Add `\#append` as alias to `\#\<\<` [\#28](https://github.com/DannyBen/victor/pull/28) ([DannyBen](https://github.com/DannyBen))

## [v0.2.2](https://github.com/DannyBen/victor/tree/v0.2.2) (2018-07-31)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.1...v0.2.2)

**Closed issues:**

- collision [\#20](https://github.com/DannyBen/victor/issues/20)

**Merged pull requests:**

- Add ability to compose SVG from smaller SVG blocks [\#27](https://github.com/DannyBen/victor/pull/27) ([DannyBen](https://github.com/DannyBen))
- Integrate with CodeClimate Code Coverage [\#25](https://github.com/DannyBen/victor/pull/25) ([DannyBen](https://github.com/DannyBen))
- Add reek config and clean some code smells [\#24](https://github.com/DannyBen/victor/pull/24) ([DannyBen](https://github.com/DannyBen))
- Test against ruby 2.5 [\#23](https://github.com/DannyBen/victor/pull/23) ([DannyBen](https://github.com/DannyBen))
- Upgrade filewatcher to version 1.0.0 [\#22](https://github.com/DannyBen/victor/pull/22) ([depfu[bot]](https://github.com/apps/depfu))

## [v0.2.1](https://github.com/DannyBen/victor/tree/v0.2.1) (2017-02-17)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.2.0...v0.2.1)

**Closed issues:**

- The VERSION constant is set at the global level [\#18](https://github.com/DannyBen/victor/issues/18)
- Select custom fonts [\#16](https://github.com/DannyBen/victor/issues/16)

**Merged pull requests:**

- Remove global include [\#19](https://github.com/DannyBen/victor/pull/19) ([DannyBen](https://github.com/DannyBen))

## [v0.2.0](https://github.com/DannyBen/victor/tree/v0.2.0) (2017-02-04)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.1.3...v0.2.0)

**Merged pull requests:**

- Add support for single line CSS [\#17](https://github.com/DannyBen/victor/pull/17) ([DannyBen](https://github.com/DannyBen))

## [v0.1.3](https://github.com/DannyBen/victor/tree/v0.1.3) (2016-11-11)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.1.1...v0.1.3)

**Merged pull requests:**

- Add defs and pattern example [\#15](https://github.com/DannyBen/victor/pull/15) ([DannyBen](https://github.com/DannyBen))
- Make style convert underscores to dashes [\#14](https://github.com/DannyBen/victor/pull/14) ([DannyBen](https://github.com/DannyBen))

## [v0.1.1](https://github.com/DannyBen/victor/tree/v0.1.1) (2016-05-29)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.1.0...v0.1.1)

**Merged pull requests:**

- Improve CSS support [\#13](https://github.com/DannyBen/victor/pull/13) ([DannyBen](https://github.com/DannyBen))

## [v0.1.0](https://github.com/DannyBen/victor/tree/v0.1.0) (2016-05-28)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.0.2...v0.1.0)

**Implemented enhancements:**

- Consider creating a new class to handle attribute conversion [\#10](https://github.com/DannyBen/victor/issues/10)
- Allow adding separate CSS style tags [\#9](https://github.com/DannyBen/victor/issues/9)
- Allow hash/array attributes in the main SVG node [\#8](https://github.com/DannyBen/victor/issues/8)
- Allow generation for SVG ready to be embedded in HTML [\#4](https://github.com/DannyBen/victor/issues/4)
- Maybe convert array attributes to space delimited [\#3](https://github.com/DannyBen/victor/issues/3)
- Allow changing templates [\#1](https://github.com/DannyBen/victor/issues/1)

**Closed issues:**

- Add support for viewBox [\#6](https://github.com/DannyBen/victor/issues/6)

**Merged pull requests:**

- Bundle update and travis with ruby 2.4 [\#21](https://github.com/DannyBen/victor/pull/21) ([DannyBen](https://github.com/DannyBen))
- Add support for styling with CSS [\#12](https://github.com/DannyBen/victor/pull/12) ([DannyBen](https://github.com/DannyBen))
- Attributes improvements [\#11](https://github.com/DannyBen/victor/pull/11) ([DannyBen](https://github.com/DannyBen))
- Allow choosing SVG template [\#7](https://github.com/DannyBen/victor/pull/7) ([DannyBen](https://github.com/DannyBen))

## [v0.0.2](https://github.com/DannyBen/victor/tree/v0.0.2) (2016-05-27)

[Full Changelog](https://github.com/DannyBen/victor/compare/v0.0.1...v0.0.2)

**Implemented enhancements:**

- Generate a readme with example images in examples folder [\#2](https://github.com/DannyBen/victor/issues/2)

**Merged pull requests:**

- Examples readme generator [\#5](https://github.com/DannyBen/victor/pull/5) ([DannyBen](https://github.com/DannyBen))

## [v0.0.1](https://github.com/DannyBen/victor/tree/v0.0.1) (2016-05-27)

[Full Changelog](https://github.com/DannyBen/victor/compare/65cc66eb1e4cd1130712a5969b3de2e8c73fb6b8...v0.0.1)
