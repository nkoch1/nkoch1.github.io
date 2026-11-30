#!/bin/bash
# Generate and serve the Jekyll site locally with live reload

set -e

# Add Ruby gem binaries to PATH
export PATH="$HOME/.local/share/gem/ruby/3.3.0/bin:$PATH"

# Navigate to script directory
cd "$(dirname "$0")"

echo "🔍 Checking dependencies..."

# Install bundler if needed
if ! command -v bundle &> /dev/null; then
    echo "Installing bundler..."
    gem install bundler
fi

# Install gems if Gemfile.lock is missing or outdated
if [ ! -d "vendor/bundle" ]; then
    echo "Installing Jekyll and dependencies..."
    bundle config set path vendor/bundle
    bundle install
fi

# Check if port 4000 is in use
if lsof -Pi :4000 -sTCP:LISTEN -t >/dev/null 2>&1; then
    echo "⚠️  Port 4000 is already in use. Killing existing process..."
    kill $(lsof -t -i :4000) 2>/dev/null || true
    sleep 1
fi

echo ""
echo "🚀 Starting Jekyll server with live reload..."
echo "📍 Visit: http://localhost:4000/"
echo "🔄 Auto-refreshes on file changes"
echo "⏹️  Press Ctrl+C to stop"
echo ""

bundle exec jekyll serve --livereload

