---
name: minimax-h3-download
description: 下载 MiniMax-H3 模型文件（Diffusion Models、Text Encoders、VAE、LoRAs）到指定路径。当用户要求下载 MiniMax-H3 模型、安装 MiniMax-H3、获取 MiniMax-H3 模型文件时触发。模型总计约 112GB。
argument-hint: <目标路径，默认 /workspace/models>
---

# MiniMax-H3 模型下载技能

## 功能

下载 MiniMax-H3 视频生成模型的完整组件：
- **Diffusion Models**: FL2VA、REF2VA（各 32GB）
- **Text Encoders**: Qwen3VL 32B INT8/NVFP4 版本（26GB/15GB）
- **VAE**: 音频 VAE、视频 VAE
- **LoRAs**: Turbo 加速 LoRA（3 个）

## 使用方法

用户提供目标路径，例如：
- `/minimax-h3-download /workspace/models`
- `/minimax-h3-download ~/models`

默认路径：`/workspace/models`

## 执行步骤

1. 检查并安装 aria2（如果未安装）
2. 创建模型目录结构
3. 下载 9 个模型文件（约 112GB）
4. 输出下载统计信息

## 模型列表

| 类型 | 文件名 | 大小 |
|------|--------|------|
| VAE | minimax_h3_audio_vae_fp32.safetensors | 578MB |
| VAE | minimax_h3_video_vae_fp16.safetensors | 4.9GB |
| Text Encoder | qwen3vl_32b_minimax_h3_int8_convrot.safetensors | 26GB |
| Text Encoder | qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors | 15GB |
| Diffusion | minimax_h3_fl2va_int8_convrot.safetensors | 32GB |
| Diffusion | minimax_h3_ref2va_int8_convrot.safetensors | 32GB |
| LoRA | minimax_h3_turbo_4step.safetensors | 744MB |
| LoRA | minimax_h3_fl2v_turbo_4step_v0.1_comfyui_alpha8-T8-convert.safetensors | 1.9GB |
| LoRA | minimax_h3_turbo_4步加速_comfyui.safetensors | 744MB |

## 资源

- `scripts/download.sh` - 主下载脚本