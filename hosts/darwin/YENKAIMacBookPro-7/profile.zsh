# Login environment for toolchains installed outside Nix on this machine.
export GPG_TTY=$(tty)
eval "$(luarocks path)"
. "$HOME/.cargo/env"
. "$HOME/.deno/env"
JAVA_8_HOME=$(/usr/libexec/java_home -v1.8)
JAVA_17_HOME=$(/usr/libexec/java_home -v17)
JAVA_18_HOME=$(/usr/libexec/java_home -v18)
JAVA_21_HOME=$(/usr/libexec/java_home -v21)
DOTNET_TOOLS="$HOME/.dotnet/tools"
JETBRAINS_TOOLBOX="$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
PYTHON2_BIN="/Library/Frameworks/Python.framework/Versions/2.7/bin"
DOCKER_BIN="$HOME/.docker/bin"
USER_BIN="$HOME/Bin"
USER_LOCAL_BIN="$HOME/.local/bin"
PLATFORM_TOOLS="$HOME/Library/Android/sdk/platform-tools"
PYTHON3_10_BIN="$HOME/Library/Python/3.10/bin"
CARGO_BIN="$HOME/.cargo/bin"
VCPKG_ROOT="$HOME/Bin/vcpkg"
ANDROID_HOME="$HOME/Library/Android/sdk"
ANDROID_EMULATOR="$ANDROID_HOME/emulator"
ANDROID_PLATFORM_TOOLS="$ANDROID_HOME/platform-tools"
ESP_IDF_PATH="$HOME/esp/v5.4.1/esp-idf/tools"
path=(
    $DOTNET_TOOLS
    $JETBRAINS_TOOLBOX
    $PYTHON2_BIN
    $DOCKER_BIN
    $USER_BIN
    $USER_LOCAL_BIN
    $PLATFORM_TOOLS
    $PYTHON3_10_BIN
    $CARGO_BIN
    $VCPKG_ROOT
    $ANDROID_EMULATOR
    $ANDROID_PLATFORM_TOOLS
    $ESP_IDF_PATH
    $path
)
PODMAN_COMPOSE_WARNING_LOGS=false
GOPATH="$HOME/Documents/Program/golang"
NVM_DIR="$HOME/.nvm"
LLVM_CONFIG_PATH="$(brew --prefix llvm)/bin/llvm-config"
LIBCLANG_PATH="$(brew --prefix llvm)/lib"
BINDGEN_EXTRA_CLANG_ARGS="--sysroot $(xcrun --show-sdk-path)"
SSH_SK_PROVIDER=/usr/lib/ssh-keychain.dylib
ENV_VARS=(
    PATH
    PODMAN_COMPOSE_WARNING_LOGS
    GOPATH
    NVM_DIR
    LLVM_CONFIG_PATH
    LIBCLANG_PATH
    BINDGEN_EXTRA_CLANG_ARGS
    SSH_SK_PROVIDER
)
typeset -x $ENV_VARS
