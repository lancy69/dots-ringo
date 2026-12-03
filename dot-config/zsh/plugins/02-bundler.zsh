# Bundler
# The best way to manage a Ruby application's gems.
# https://bundler.io

if (( ! $+commands[bundler] )); then
	warn "bundler: command not exist, skipping plugin..."
	return 0
fi

export BUNDLE_USER_CACHE="$XDG_CACHE_HOME/bundle"
export BUNDLE_USER_CONFIG="$XDG_CONFIG_HOME/bundle/config"
export BUNDLE_USER_PLUGIN="$XDG_DATA_HOME/bundle"
