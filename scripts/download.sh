#!/bin/bash

# ======================================================================
# MiniMax-H3 模型下载脚本
# 功能：下载 diffusion_models, text_encoders, vae, loras
# 用法：./download.sh <目标路径>
# ======================================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 获取目标路径参数
TARGET_PATH="${1:-/workspace/models}"

TOTAL=0
SUCCESS=0
FAILED=0
declare -a STATUS_LIST=()

# -------------------- 检查 aria2 --------------------
check_aria2() {
    if ! command -v aria2c &> /dev/null; then
        echo -e "${YELLOW}aria2 未安装，正在安装...${NC}"
        apt-get update && apt-get install -y aria2
    fi
}

# -------------------- 创建目录 --------------------
create_directories() {
    echo -e "${BLUE}正在创建目录结构...${NC}"
    mkdir -p "${TARGET_PATH}/diffusion_models"
    mkdir -p "${TARGET_PATH}/text_encoders"
    mkdir -p "${TARGET_PATH}/vae"
    mkdir -p "${TARGET_PATH}/loras"
    echo -e "${GREEN}目录创建完成！${NC}\n"
}

# -------------------- 下载函数 --------------------
download_model() {
    local url=$1
    local filename=$2
    local directory=$3
    local description=$4

    echo -e "${YELLOW}正在下载 ${description} (${filename})...${NC}"

    if aria2c -x 4 -s 4 -c "$url" -o "$filename" -d "$directory"; then
        echo -e "${GREEN}✅ ${description} 下载成功！${NC}"
        STATUS_LIST+=("✅ $filename - $description")
        ((SUCCESS++))
    else
        echo -e "${RED}❌ ${description} 下载失败！${NC}"
        STATUS_LIST+=("❌ $filename - $description")
        ((FAILED++))
    fi
    ((TOTAL++))
}

# -------------------- 主函数 --------------------
main() {
    echo -e "${BLUE}==================================================${NC}"
    echo -e "${BLUE}MiniMax-H3 模型下载脚本${NC}"
    echo -e "${BLUE}目标路径: ${TARGET_PATH}${NC}"
    echo -e "${BLUE}==================================================${NC}\n"

    check_aria2
    create_directories

    # 1. VAE (音频)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/8e505d95dd1561d47abd43d4238fd40d9bb1ae9e147ed0a4cba778d76ae4db48?name=minimax_h3_audio_vae_fp32.safetensors" \
        "minimax_h3_audio_vae_fp32.safetensors" \
        "${TARGET_PATH}/vae" \
        "MiniMax-H3 音频 VAE (FP32)"

    # 2. VAE (视频)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/7c1f131492e7eddacaac9069a61b81bdd39de5cc96561e677c5eab1cdce5e522?name=minimax_h3_video_vae_fp16.safetensors" \
        "minimax_h3_video_vae_fp16.safetensors" \
        "${TARGET_PATH}/vae" \
        "MiniMax-H3 视频 VAE (FP16)"

    # 3. Text Encoders (INT8)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/bc2ced0fbea64757fa9acddccfc0b3f4819d1dcf1da6c124d690d368be283923?name=qwen3vl_32b_minimax_h3_int8_convrot.safetensors" \
        "qwen3vl_32b_minimax_h3_int8_convrot.safetensors" \
        "${TARGET_PATH}/text_encoders" \
        "Qwen3VL 32B MiniMax-H3 (INT8)"

    # 4. Text Encoders (NVFP4)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/35a88d51044231fe332301d7a62aa81e3f2cba62febeb446e2c1e3e0ef76f2c6?name=qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors" \
        "qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors" \
        "${TARGET_PATH}/text_encoders" \
        "Qwen3VL 32B MiniMax-H3 (NVFP4)"

    # 5. Diffusion Models (FL2VA)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/7ad4c73e6e378b822ffd1629f27f632d3787d95f5e468e3af958f98c58df96a5?name=minimax_h3_fl2va_int8_convrot.safetensors" \
        "minimax_h3_fl2va_int8_convrot.safetensors" \
        "${TARGET_PATH}/diffusion_models" \
        "MiniMax-H3 FL2VA (INT8)"

    # 6. Diffusion Models (REF2VA)
    download_model \
        "https://cnb.cool/ai-models/Comfy-Org/MiniMax-H3/-/lfs/9eef934046a0671bc8a5daf87100705e1478419c574cfde70c50fbe6885f76a9?name=minimax_h3_ref2va_int8_convrot.safetensors" \
        "minimax_h3_ref2va_int8_convrot.safetensors" \
        "${TARGET_PATH}/diffusion_models" \
        "MiniMax-H3 REF2VA (INT8)"

    # 7. LoRA (Turbo 4-step)
    download_model \
        "https://cnb.cool/ai-models/larryvrh/MiniMax-H3-Turbo-Lora/-/lfs/c468c61ebf715699b5a710fed016654e4a244195ce2e1c4f9f84dc63f82da905?name=minimax_h3_turbo_4step.safetensors" \
        "minimax_h3_turbo_4step.safetensors" \
        "${TARGET_PATH}/loras" \
        "MiniMax-H3 Turbo LoRA (4-step)"

    # 8. LoRA (FL2V Turbo)
    download_model \
        "https://cnb.cool/wenxinqiling/M-H3-lora/-/lfs/35a4465a7911c8917c8ba3cfd2991270184474dc2fa9122bbdecaff15d7c1b39?name=minimax_h3_fl2v_turbo_4step_v0.1_comfyui_alpha8-T8-convert.safetensors" \
        "minimax_h3_fl2v_turbo_4step_v0.1_comfyui_alpha8-T8-convert.safetensors" \
        "${TARGET_PATH}/loras" \
        "MiniMax-H3 FL2V Turbo LoRA (v0.1)"

    # 9. LoRA (Turbo 4步加速)
    download_model \
        "https://cnb.cool/wenxinqiling/M-H3-lora/-/lfs/35946f9f2957c2766e28b627c88169535249dd07a3040ce3c2c8c99951fdbc7b?name=minimax_h3_turbo_4步加速_comfyui.safetensors" \
        "minimax_h3_turbo_4步加速_comfyui.safetensors" \
        "${TARGET_PATH}/loras" \
        "MiniMax-H3 Turbo 4步加速 LoRA"

    # -------------------- 统计信息 --------------------
    echo -e "\n${BLUE}==================================================${NC}"
    echo -e "${BLUE}下载完成！统计信息：${NC}"
    echo -e "${BLUE}==================================================${NC}"

    echo -e "\n${GREEN}══════════════════════════════════════════${NC}"
    echo -e "${GREEN}📊 下载统计${NC}"
    echo -e "${GREEN}══════════════════════════════════════════${NC}"
    echo -e "📦 总计模型数: ${TOTAL}"
    echo -e "✅ 成功下载: ${SUCCESS}"
    echo -e "❌ 失败下载: ${FAILED}"

    if [ $FAILED -eq 0 ]; then
        echo -e "\n🎉 ${GREEN}所有模型下载成功！${NC}"
    else
        echo -e "\n⚠️ ${YELLOW}有 ${FAILED} 个模型下载失败。${NC}"
    fi

    echo -e "\n${GREEN}══════════════════════════════════════════${NC}"
    echo -e "${GREEN}📁 模型目录结构${NC}"
    echo -e "${GREEN}══════════════════════════════════════════${NC}"
    echo -e "🧠  Diffusion Models: ${TARGET_PATH}/diffusion_models"
    echo -e "📝  Text Encoders: ${TARGET_PATH}/text_encoders"
    echo -e "🎨  VAE: ${TARGET_PATH}/vae"
    echo -e "🔧  LoRAs: ${TARGET_PATH}/loras"

    echo -e "\n${GREEN}══════════════════════════════════════════${NC}"
    echo -e "${GREEN}📋 下载模型列表${NC}"
    echo -e "${GREEN}══════════════════════════════════════════${NC}"
    for item in "${STATUS_LIST[@]}"; do
        echo -e "$item"
    done

    [ $FAILED -gt 0 ] && exit 1 || exit 0
}

main