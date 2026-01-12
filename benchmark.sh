export PYTHONPATH=/home/x30060150/sglang/python:$PYTHONPATH
python3 -m sglang.bench_serving \
  --backend sglang \
  --host 127.0.0.1 --port 8080 \
  --num-prompts 128 \
  --model /home/weights/Qwen3-32B \
  --dataset-path /home/x30060150/ShareGPT_V3_unfiltered_cleaned_split.json \
  --dataset-name random \
  --random-input-len 128 \
  --random-output-len 1512 \
  --max-concurrency 64 \
  --output-file sglang_random.jsonl \
  --output-details \
  #> sglang_bench.log 2>&1
