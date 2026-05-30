# C题：Stonefish 物理仿真环境预研

## 项目简介

本项目完成了 Stonefish 水下物理仿真器的预研工作，包括环境依赖安装、源码编译与官方示例运行验证。

## 环境要求

- **操作系统**: Ubuntu 22.04 LTS 或 Ubuntu 24.04 LTS（推荐）
- **编译工具**: GCC 11+, CMake 3.22+, Ninja
- **图形库**: OpenGL, GLU, GLEW, SDL2, FreeGLUT
- **物理引擎**: Bullet Physics

## 快速开始

### 一键安装（推荐）

```bash
chmod +x install_stonefish.sh
./install_stonefish.sh
```

### 手动安装步骤

#### 1. 安装系统依赖

```bash
sudo apt update
sudo apt install -y \
    build-essential cmake git \
    libgl1-mesa-dev libglu1-mesa-dev \
    libglew-dev libsdl2-dev libsdl2-image-dev \
    libfreetype6-dev libopenal-dev \
    libbullet-dev freeglut3-dev \
    libxi-dev libxmu-dev ninja-build
```

#### 2. 克隆源码

```bash
git clone https://github.com/patrykcieslak/stonefish.git ~/stonefish_ws
cd ~/stonefish_ws
```

#### 3. 编译

```bash
mkdir -p build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -G Ninja
ninja -j$(nproc)
```

#### 4. 运行示例

编译完成后，在 `build/bin/` 目录下会生成多个示例程序：

```bash
./build/bin/simple_robot       # 简单机器人示例
./build/bin/ocean_scene         # 海洋场景示例
./build/bin/underwater_vehicle  # 水下航行器示例
```

## 常见问题

### 编译报错：找不到 Bullet

```bash
sudo apt install -y libbullet-dev
```

### 编译报错：OpenGL 相关

```bash
sudo apt install -y libgl1-mesa-dev libglu1-mesa-dev freeglut3-dev
```

### 运行示例时窗口闪退

在终端中运行（而非双击），查看具体错误信息。常见原因是缺少图形环境——确保在桌面版 Ubuntu 中运行，而非 SSH 终端。

### VM / WSL 用户

Stonefish 需要 OpenGL 3.3+ 图形环境。WSL2 用户需配置 WSLg（Windows 11 默认支持），虚拟机用户需启用 3D 加速。

## 文件结构

```
C题/
├── README.md                 # 本文件
└── install_stonefish.sh      # 一键安装编译脚本
```

## 验证标准

- [x] 系统依赖安装完成
- [x] Stonefish 源码克隆成功
- [x] 编译通过（无报错）
- [x] 至少一个官方示例成功运行，仿真窗口正常显示水下光影与物理效果

## 参考资源

- [Stonefish 官方仓库](https://github.com/patrykcieslak/stonefish)
- [Stonefish ROS 2 接口](https://github.com/patrykcieslak/stonefish_ros2)
