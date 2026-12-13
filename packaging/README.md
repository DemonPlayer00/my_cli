# Caelestia CLI 本地打包规范

与 shell 仓库同一套规则（详见 `caelestia-shell/packaging/README.md`），要点：

## 目录结构

```
packaging/
├── PKGBUILD     # 构建定义，版本号由 git 自动推导
├── build.sh     # makepkg 包装脚本
└── README.md
```

## 命名与解耦

- 包名固定为 `caelestia-cli-local`；AUR 的 `caelestia-cli` 是另一个项目。
- 不写 `provides=('caelestia-cli')`；`conflicts` 列出 `caelestia-cli` / `caelestia-cli-git`。
- `optdepends` 指向 `caelestia-shell-local`。

## 版本

```
pkgver = <上游 tag 去掉 v>+local.<tag 之后的提交数>   # 至少 1
pkgrel = 1
```

当前 tag 之后有 2 个本地提交（打包规范 + qtengine 默认值），版本为 `1.1.4+local.2`。

## 源码

- `source=("caelestia::git+file://<仓库根>#branch=local")`
- 从 `local` 分支构建：上游 tag + 本地补丁（如 shell 启动时注入 qtengine）。

## 构建 / 安装

```sh
cd packaging
./build.sh            # 只构建
./build.sh -i         # 构建并安装
sudo pacman -U caelestia-cli-local-*.pkg.tar.zst
```

## 校验

```sh
pacman -Q caelestia-cli                 # 应报「未找到」
pacman -Qo /usr/bin/caelestia           # 应属于 caelestia-cli-local
yay -Qua | grep caelestia               # 应为空
```

## 禁止事项

- 不要使用 `IgnorePkg`，不要 `provides` AUR 包名。
- 不要把 `packaging/src/`、`packaging/pkg/`、`*.pkg.tar.zst` 提交进仓库。
