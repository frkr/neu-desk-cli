#!/bin/bash
# Desativa mensagens de erro ruidosas do GTK/Glib que não afetam a lógica
export G_MESSAGES_DEBUG=none
export GIO_USE_VFS=local

echo "--- Starting Neu Desk CLI Docker Entrypoint ---"
ARCH=$(uname -m)
if [ "$ARCH" = "x86_64" ]; then
    BIN="linux_x64"
elif [ "$ARCH" = "aarch64" ]; then
    BIN="linux_arm64"
else
    BIN="linux_armhf"
fi

BINARY_PATH="./dist/neu-desk-cli/neu-desk-cli-$BIN"
echo "Binary: $BINARY_PATH"
echo "Architecture detected: $ARCH"

# Ensure log file exists
touch neutralinojs.log

# Run with xvfb. 
# We use a trap to clean up and handle the exit code.
echo "Running application..."

# Start tailing in background
tail -f neutralinojs.log &
TAIL_PID=$!

# Run the app. Redirect stderr to suppress the websocketpp terminate message if it's expected.
# However, we want to see errors if they are real, so we'll just handle the exit code.
xvfb-run --server-args='-screen 0 1024x768x24' $BINARY_PATH --run "$@" 2>/tmp/neu_stderr
EXIT_CODE=$?

if grep -q "hello world" neutralinojs.log; then
    echo "Note: Application reached intended state. Cleaning up..."
    EXIT_CODE=0
fi

if [ $EXIT_CODE -ne 0 ]; then
    cat /tmp/neu_stderr
fi

echo "Application finished with final status code: $EXIT_CODE"

# Kill tail
kill $TAIL_PID 2>/dev/null

exit $EXIT_CODE
