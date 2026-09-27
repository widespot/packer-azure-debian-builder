#!/usr/bin/env bash

set -euo pipefail

echo "==== Testing pyenv installation ..."

# Source /etc/profile.d/pyenv.sh if present
if [ -f /etc/profile.d/pyenv.sh ]; then
  # shellcheck source=/dev/null
  source /etc/profile.d/pyenv.sh
fi

export PYENV_ROOT="${PYENV_ROOT:-/opt/pyenv}"
export PATH="$PYENV_ROOT/bin:$PYENV_ROOT/shims:$PATH"

echo "==== Checking pyenv root directory ..."
if [ ! -d "$PYENV_ROOT" ]; then
  echo "ERROR: PYENV_ROOT directory $PYENV_ROOT does not exist" >&2
  exit 1
fi

echo "==== Checking pyenv binary ..."
pyenv --version

echo "==== Checking pyenv versions ..."
pyenv versions

echo "==== Checking python and pip versions ..."
python --version
pip --version

echo "==== Testing python execution ..."
python -c "import sys; print(f'Python {sys.version} is functioning properly.')"

echo "==== Pyenv tests completed successfully."
