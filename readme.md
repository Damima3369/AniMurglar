# NixOS Package for AniMurglar

[Русский](#русский) | [English](#english)

---

## Русский

Неофициальный Nix-пакет для [AniMurglar](https://github.com/badmannersteam/AniMurglar), собранный из официального AppImage (`x86_64-linux`). Позволяет легко встроить приложение в конфигурацию NixOS как нативный пакет без ручного запуска AppImage.

### ✨ Особенности пакета

* **Рабочая директория в пользовательском каталоге:** обёртка автоматически создаёт и передаёт приложению постоянный путь `~/.local/share/AniMurglar` (учитывается `XDG_DATA_HOME`), где хранятся папки `logs`, `temp` и `output`. При желании путь можно переопределить через переменную окружения `APPIMAGE`.
* **Интеграция с рабочим столом:** готовый `.desktop`-файл и иконка приложения.
* **Автообновление:** версии и хеши регулярно проверяются и обновляются через GitHub Actions.

### ⚠️ Дисклеймер / Отказ от ответственности

* **Я НЕ являюсь создателем или разработчиком AniMurglar.**
* Данный репозиторий содержит **исключительно код сборки (рецепт) пакета** для операционной системы NixOS.
* Все права на оригинальный продукт, торговые марки и интеллектуальную собственность принадлежат его законным владельцам ([badmannersteam](https://github.com/badmannersteam)).
* Продукт распространяется «как есть», используйте на свой страх и риск.

---

### 🚀 Установка

#### Вариант 1.1: Прямое использование через Flakes

Добавьте репозиторий в `inputs` вашего `flake.nix`:

```nix
inputs = {
  animurglar = {
    url = "github:Damima3369/AniMurglar";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};
```

И подключите пакет напрямую в `configuration.nix`:

```nix
environment.systemPackages = [
  inputs.animurglar.packages.${pkgs.stdenv.hostPlatform.system}.default
];
```

#### Вариант 1.2: Подключение через Overlay (Рекомендуемый)

Добавьте репозиторий в `inputs` вашего `flake.nix`:

```nix
inputs = {
  animurglar = {
    url = "github:Damima3369/AniMurglar";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};
```

Подключите оверлей в `outputs` вашего `flake.nix`:

```nix
outputs = { self, nixpkgs, animurglar, ... }@inputs: {
  nixosConfigurations.your-hostname = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      ./configuration.nix
      {
        nixpkgs.overlays = [ animurglar.overlays.default ];
      }
    ];
  };
};
```

После этого пакет станет доступен в `pkgs`, и его можно добавить в `configuration.nix` максимально лаконично:

```nix
environment.systemPackages = with pkgs; [
  animurglar
];
```

#### Вариант 2: Без Flakes (Классический NixOS)

Добавьте следующий импорт прямо в список пакетов вашего `configuration.nix`:

```nix
environment.systemPackages = [
  (import (builtins.fetchGit {
    url = "https://github.com/Damima3369/AniMurglar.git";
    ref = "main";
  }) { inherit pkgs; })
];
```

### ⚡ Быстрый запуск без установки

Попробовать приложение без добавления в систему:

```bash
nix run github:Damima3369/AniMurglar
```

---

## English

Unofficial Nix package for [AniMurglar](https://github.com/badmannersteam/AniMurglar), built directly from the official AppImage (`x86_64-linux`). Allows seamless integration into your NixOS configuration as a native package without manually managing AppImage files.

### ✨ Features

* **Persistent user data directory:** the wrapper automatically initializes `~/.local/share/AniMurglar` (respecting `XDG_DATA_HOME`) and passes it to the application for `logs`, `temp`, and `output` storage. You can override this path manually via the `APPIMAGE` environment variable.
* **Desktop integration:** includes a `.desktop` entry and application icon.
* **Automated updates:** releases and hashes are automatically tracked and updated via GitHub Actions.

### ⚠️ Disclaimer

* **I am NOT the creator or developer of AniMurglar.**
* This repository contains **only the packaging code (derivation)** for the NixOS operating system.
* All rights, trademarks, and intellectual property belong to their respective owners ([badmannersteam](https://github.com/badmannersteam)).
* This package is provided "as is", use it at your own risk.

---

### 🚀 Installation

#### Option 1.1: Direct Usage via Flakes

Add this repository to `inputs` in your `flake.nix`:

```nix
inputs = {
  animurglar = {
    url = "github:Damima3369/AniMurglar";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};
```

Then add the package directly inside your `configuration.nix`:

```nix
environment.systemPackages = [
  inputs.animurglar.packages.${pkgs.stdenv.hostPlatform.system}.default
];
```

#### Option 1.2: Clean Setup via Overlay (Recommended)

Add this repository to `inputs` in your `flake.nix`:

```nix
inputs = {
  animurglar = {
    url = "github:Damima3369/AniMurglar";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};
```

Pass the overlay inside `outputs` of your `flake.nix`:

```nix
outputs = { self, nixpkgs, animurglar, ... }@inputs: {
  nixosConfigurations.your-hostname = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      ./configuration.nix
      {
        nixpkgs.overlays = [ animurglar.overlays.default ];
      }
    ];
  };
};
```

Now `animurglar` is injected into `pkgs`, allowing for a clean syntax in `configuration.nix`:

```nix
environment.systemPackages = with pkgs; [
  animurglar
];
```

#### Option 2: Legacy / Non-Flakes

Add this import directly to the package list in your `configuration.nix`:

```nix
environment.systemPackages = [
  (import (builtins.fetchGit {
    url = "https://github.com/Damima3369/AniMurglar.git";
    ref = "main";
  }) { inherit pkgs; })
];
```

### ⚡ Try Without Installing

Test the application on the fly without adding it to your system configuration:

```bash
nix run github:Damima3369/AniMurglar
```