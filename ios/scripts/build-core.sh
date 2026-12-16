#!/bin/bash
# Experimental build probe, not included in the SwiftUI shell. It may fail until
# desktop/TUI-only dependencies are separated from the provider/safety core.
set -euo pipefail
cd "$(dirname "$0")/../.."
for target in aarch64-apple-ios aarch64-apple-ios-sim x86_64-apple-ios; do
  rustup target add "$target"
  cargo rustc --locked --release --lib --target "$target" --crate-type staticlib
done
mkdir -p ios/build/simulator
lipo -create target/aarch64-apple-ios-sim/release/libmoviebox_tui.a target/x86_64-apple-ios/release/libmoviebox_tui.a -output ios/build/simulator/libmoviebox_tui.a
printf '%s\n' 'Static archives produced. A stable C ABI, headers, and reviewed gate are still required before linking.'
