# Derrick Nix-Config
目前配置只有Mac

### Mac抓取哪些設定改哪些plist
```shell
sudo fs_usage -w | grep plist
```

## NixOS 專屬
### `hosts/nixos/{主機名}/meta.nix`
```nix
{...}: {
  # --- 基礎系統屬性 (Basic System Properties) ---
  # 目標機器的 CPU 架構，常見值有 "x86_64-linux", "aarch64-linux" (ARM)
  system = "aarch64-linux";
  # 該機器上的主要管理使用者名稱
  user = "derrick";
  # 使用者層要載入的程式："desktop" 或 "server"（必填）
  profile = "desktop";
  # [可選] 本機 repo 路徑；設定後 config/ 會以可寫連結接上
  repoPath = "/home/derrick/nix-config";
  # NixOS 相容性版本。重要：除非進行數據遷移，否則應維持安裝時的版本
  stateVersion = "25.11";

  # --- 部署設定 (Colmena Deployment Settings) ---
  
  deployment = {
    # 目標機器的 IP 地址或網域名稱
    targetHost = "172.16.125.137";
    
    # 遠端 SSH 登入帳號
    targetUser = "derrick";
    
    # SSH 連接埠，預設為 22
    targetPort = 22;
    
    # 是否在目標機器上執行編譯。
    # 當管理機 (如 Mac) 與目標機架構不同時，設為 true 可避免複雜的交叉編譯設定
    buildOnTarget = true;

    # [可選] 允許在本地執行 sudo 時不需輸入密碼
    # targetUser 必須在目標機器的 wheel 群組且 sudo 免密碼設定正確
    # privileged = true;

    # [可選] 部署策略：可以是 "switch" (預設), "boot", "test", "dry-activate"
    # action = "switch";
  };

  # --- 動態功能注入 (Dynamic Feature Injection) ---

  # 額外要載入的 Nix 模組路徑清單
  # 這是 Rust 管理系統控制主機功能的「開關」
  # 例如：extraModules = [ (self + "/modules/nixos/virtualisation/docker.nix") ];
  extraModules = [ ];
  # 這裡可以放任何你想傳遞給 default.nix 或其他模組的自定義資料
  # 例如：標記這台機器是 "production" 還是 "staging"
  # tags = [ "web-server" "database" ];

  # 防火牆預設定義好的Service name
  firewall-tags = ["ssh"]

  # --- 自定義變數 (Custom Variables) ---
  
}
```
## 目錄分層
| 位置 | 用途 | 載入方式 |
|---|---|---|
| `home/profiles/common/` | 每台都裝的基本程式（CLI） | 自動 |
| `home/profiles/desktop/` | 桌面程式 | `profile = "desktop"` 時自動 |
| `home/profiles/server/` | 伺服器專用程式 | `profile = "server"` 時自動 |
| `config/{common,darwin,hm,nixos}/` | 程式的原始設定檔，連結到 `~/.config` | 由對應程式的 `.nix` 用 `configLink` 連結 |
| `modules/nixos/`、`modules/darwin/` | 系統功能 | 在主機 `meta.nix` 的 `extraModules` 列出 |
| `hosts/<平台>/<主機>/` | 單一主機 | 自動 |

- 每台主機的 `meta.nix` 必須設定 `profile`（`"desktop"` 或 `"server"`），規則在 `home/layers.nix`。
- 各 profile 內，跨平台的程式直接放；平台專用的放 `darwin/`、`hm/`、`nixos/` 子資料夾。
- 平台：`darwin` 是 macOS，`nixos` 是 NixOS，`hm` 是只用 Home Manager 的其他 Linux。
- `<name>/<name>.nix`：資料夾與檔案同名才會載入。
- 資料夾結尾是 `.no` 就忽略。只有一台不要時，在該主機用 `lib.mkForce false`。
- `meta.nix` 有設 `repoPath`（本機 repo 路徑）時，`config/` 以可寫連結接上，改檔立即生效，repo 不能搬家；沒設時是唯讀副本，要重新部署才更新。

## macOS：`YENKAIMacBookPro-7`
- Determinate Nix 管 daemon，自訂設定在 `modules/darwin/nix/determinate.nix`。
- Homebrew 清單在該主機的 `Brewfile`；未列出的軟體不會被移除。
- `modules/darwin/homebrew/declarative.nix` 會移除未宣告的軟體，不要用在這台。
- `~/.zshrc` 由 Nix 產生且唯讀。安裝程式要加的內容放 `~/.zshrc.local`，私人環境變數放 `~/.zshenv.local`。
- `~/.ssh/config`、`~/.gitconfig*` 含私人主機資訊，不納入。

首次 switch 前：
```shell
# nix-darwin 不認得的 /etc 檔案，不改名 activation 會中止
for f in zshenv pam.d/sudo_local nix/nix.custom.conf; do
  sudo mv "/etc/$f" "/etc/$f.before-nix-darwin"
done
# 保留私人環境變數（SOPS、SSH agent）
cp ~/.zshenv ~/.zshenv.local
# 否則 tmux 會同時讀新舊兩份設定
mv ~/.tmux.conf ~/.tmux.conf.before-nix
```
