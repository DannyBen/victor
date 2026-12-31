---
runpage:
  required: [version]
  dependencies: [git, gem, curl, ruby]
  workdir: self
---

# Victor release checklist

Release verification for Victor. Run this document with
[runpage](https://github.com/DannyBen/runpage):

```console :noop
runpage release.md version:0.5.1 --show
runpage release.md version:0.5.1
```

Use `--show` to preview the checks without running them. Set
`VICTOR_SITE_DIR` if your `victor-book` checkout is outside `/vagrant/sites/victor`.

## Baseline

```bash Verify git is on master and clean
test "$(git branch --show-current)" = master && test -z "$(git status --porcelain)"
```

```bash Verify version in version.rb
grep -Fq "VERSION = '{{ version }}'" lib/victor/version.rb
```

```bash Verify local gem is installed
gem list --local --exact victor --installed --version "{{ version }}" >/dev/null
```

## RubyGems

```bash Verify published gem version
curl -fsS -o /dev/null "https://rubygems.org/gems/victor/versions/{{ version }}"
```

## Git release

```bash Verify local Git tag
git rev-parse --quiet --verify "refs/tags/v{{ version }}" >/dev/null
```

```bash Verify changelog
grep -Fq "v{{ version }}" CHANGELOG.md
```

```bash Verify GitHub tag
curl -fsS -o /dev/null "https://github.com/DannyBen/victor/tree/v{{ version }}"
```

## Published release

```bash Verify GitHub release
location=$(
  curl -fsSI https://github.com/DannyBen/victor/releases/latest |
    tr -d '\r' |
    awk 'tolower($1) == "location:" { print $2 }' |
    tail -n 1
)
test "$location" = "https://github.com/DannyBen/victor/releases/tag/v{{ version }}"
```

## Documentation

```bash Verify local documentation is on master and clean
site="${VICTOR_SITE_DIR:-/vagrant/sites/victor}"
test "$(git -C "$site" branch --show-current)" = master &&
  test -z "$(git -C "$site" status --porcelain)"
```

```bash Verify local documentation version
site="${VICTOR_SITE_DIR:-/vagrant/sites/victor}"
ruby -ryaml -e '
  abort unless YAML.load_file(ARGV[0]).dig("branding", "label") == ARGV[1]
' "$site/retype.yml" "v{{ version }}"
```

```bash Verify remote documentation version
curl -fsS "https://raw.githubusercontent.com/DannyBen/victor-book/master/retype.yml" |
  grep -Fq "label: v{{ version }}"
```
