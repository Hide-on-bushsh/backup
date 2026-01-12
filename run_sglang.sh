export PYTHONPATH=/home/x30060150/sglang/python:$PYTHONPATH
#export ASCEND_RT_VISIBLE_DEVICES=2,3,6,7
export ASCEND_LAUNCH_BLOCKING=1
#export SGLANG_SET_CPU_AFFINITY=1
#export PYTORCH_NPU_ALLOC_CONF=expandable_segments:True
#export STREAMS_PER_DEVICE=32
#export HCCL_OP_EXPANSION_MODE=AIV
#export SGLANG_ENABLE_OVERLAP_PLAN_STREAM=1
#export SGLANG_ENABLE_SPEC_V2=1
#export CURL_CA_BUNDLE=""
#export REQUESTS_CA_BUNDLE=""
#export PYTHONHTTPSVERIFY=0
#export REQUESTS_CA_BUNDLE=""
#export CURL_CA_BUNDLE=""
#export SSL_CERT_FILE=""
export SGLANG_USE_MODELSCOPE=True
#export HF_HUB_DOWNLOAD_TIMEOUT=600
#export HF_TRANSFER_TIMEOUT=600
#export HF_HUB_DISABLE_TELEMETRY=1
#export HF_HUB_ENABLE_HF_TRANSFER=False
python -m sglang.launch_server \
--model-path HuggingFaceTB/SmolLM2-135M-Instruct \
--host 127.0.0.1 \
--port 8080 \
--attention-backend ascend \
--mem-fraction-static 0.7 \
--base-gpu-id 0 \
--log-level debug \
--log-level-http debug \
--download-dir /home/weights \
--disable-cuda-graph

#--pp-size 2 \
#--chunked-prefill-size 12288 \
#--enable-dynamic-chunking


#--enable-nan-detection \
#--dtype float16
#--speculative-algorithm EAGLE3 \
#--speculative-draft-model-path /home/weights/Qwen3-32B-Eagle3 \



#--chunked-prefill-size 18432 \
#--enable-dynamic-batch-tokenizer \
#--dynamic-batch-tokenizer-batch-timeout 0


#--enable-dynamic-chunking 


#--enable-fp32-lm-head


#--kv-cache-dtype fp8_e4m3 \
#--quantization-param-path kv_cache_scales_llama3_8b.json \
#--disable-cuda-graph \
#--dtype bfloat16 \


#--disable-cuda-graph \
#--fastapi-root-path /haha

#--revision master \
#--download-dir /home/weights/clip-vit-large-patch14-336 \
#--is-embedding
#--trust-remote-code \


#--disable-cuda-graph \
#--mem-fraction-static 0.8 \
#--enable-hierarchical-cache \
#--hicache-ratio 2.5
#--enable-lora \
#--lora-backend torch_native \
#--max-lora-rank 32 \
#--lora-target-modules 'q_proj' 'k_proj' 'v_proj' 'o_proj' 'gate_proj' 'up_proj' 'down_proj' \
#--lora-paths /home/weights/yimei_lora_model_based_Qwen3-30B-A3B-Instruct-2507/sft \
#--reasoning-parser qwen3
#--expert-distribution-recorder-mode stat \
#--disable-cuda-graph \
#--disable-overlap-schedule

#--enable-hierarchical-cache

#--moe-a2a-backend deepep \
#--deepep-mode normal \
#--enable-dp-attention \
#--deepep-mode low_latency \
#--enable-two-batch-overlap \
#--enable-dp-attention \

#--cpu-offload-gb 3 \
#--offload-num-in-group 4 \
#--offload-prefetch-step 2 \
#--offload-mode cpu \
#--offload-group-size 32 \

#--speculative-algorithm EAGLE3 \
#--speculative-draft-model-path /home/weights/Qwen3-32B-Eagle3 \
#--speculative-num-steps 1 \
#--speculative-eagle-topk 1 \
#--speculative-num-draft-tokens 2 \
#--enable-nan-detection

#--enable-custom-logit-processor
#--enable-dynamic-batch-tokenizer \
#--dynamic-batch-tokenizer-batch-size 4 \
#--dynamic-batch-tokenizer-batch-timeout 0.01
#--offload-group-size 32 \
#--offload-num-in-group 4 \
#--offload-prefetch-step 2 \
#--offload-mode cpu \
#--enable-double-sparsity \
#--ds-channel-config-path /home/x30060150/sglang/test/srt/double-sparsity-config-Llama-3.1-8B-Instruct.json \
#--ds-heavy-channel-num 32 \
#--ds-heavy-channel-type k \
#--ds-heavy-token-num 512 \
#--ds-sparse-decode-threshold 0 \

#--enable-nan-detection
#--torch-compile-max-bs 4 \
#--enable-torch-compile \
#--disable-cuda-graph \
#--enable-two-batch-overlap \
#--enable-dp-attention \
#--moe-a2a-backend deepep \
#--deepep-mode normal \
#--disable-cuda-graph \
#--enable-hierarchical-cache \
#--hicache-ratio 2.5 \
#--hicache-size 30 \
#--hicache-write-policy write_back
#--mm-process-config '{"image":{"max_pixels":1048576},"video":{"fps":3,"max_pixels":302112,"max_frames":30}}'
#--device npu \
#--trust-remote-code \
