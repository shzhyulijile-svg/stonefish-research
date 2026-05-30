#!/bin/bash
# ============================================================
# Stonefish 物理仿真环境 — 一键安装编译脚本
# 适用于 Ubuntu 22.04 / 24.04 LTS
# ============================================================
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info()  { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

STONEFISH_DIR="$HOME/stonefish_ws"
JOBS=$(nproc)

# ---------- Step 1: 系统依赖 ----------
log_info "Step 1/4: 安装系统依赖..."
sudo apt update
sudo apt install -y \
    build-essential cmake git \
    libgl1-mesa-dev libglu1-mesa-dev libglm-dev \
    libglew-dev libsdl2-dev libsdl2-image-dev \
    libfreetype6-dev libopenal-dev \
    libbullet-dev \
    freeglut3-dev \
    libxi-dev libxmu-dev \
    ninja-build

# ---------- Step 2: 克隆源码 ----------
log_info "Step 2/4: 克隆 Stonefish 源码..."
if [ -d "$STONEFISH_DIR" ]; then
    log_warn "目录 $STONEFISH_DIR 已存在，跳过克隆"
else
    git clone https://github.com/patrykcieslak/stonefish.git "$STONEFISH_DIR"
fi

# ---------- Step 3: 编译 ----------
log_info "Step 3/4: 编译 Stonefish..."
cd "$STONEFISH_DIR"
mkdir -p build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -G Ninja
ninja -j"$JOBS"

log_info "编译完成。"

# ---------- Step 4: 运行示例 ----------
log_info "Step 4/4: 运行官方示例..."
echo ""
echo "可用的示例程序:"
ls "$STONEFISH_DIR/build/bin" 2>/dev/null || echo "  (未找到二进制文件，请检查编译输出)"

echo ""
log_info "尝试运行第一个示例 (simple_robot)..."
EXAMPLE="$STONEFISH_DIR/build/bin/simple_robot"
if [ -f "$EXAMPLE" ]; then
    log_info "启动: $EXAMPLE"
    "$EXAMPLE"
else
    log_warn "示例程序不存在，请手动检查 build/bin/ 目录"
fi

echo ""
log_info "安装完成！Stonefish 目录: $STONEFISH_DIR"
