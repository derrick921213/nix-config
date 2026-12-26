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
USER_BIN="$HOME/Bin"
USER_LOCAL_BIN="$HOME/.local/bin"
CARGO_BIN="$HOME/.cargo/bin"
path=(
    $DOTNET_TOOLS
    $USER_BIN
    $USER_LOCAL_BIN
    $CARGO_BIN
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
