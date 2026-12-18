#!/bin/bash
# Read-only hardware and local AI scan for the App build planner. Changes nothing.
j(){ printf '%s' "$1" | sed 's/\\/\\\\/g;s/"/\\"/g'; }
os="macOS $(sw_vers -productVersion)"; arch=$(uname -m); cpu=$(sysctl -n machdep.cpu.brand_string); cores=$(sysctl -n hw.ncpu)
ram=$(( $(sysctl -n hw.memsize) / 1073741824 )); gpu=$(system_profiler SPDisplaysDataType 2>/dev/null | awk -F': ' '/Chipset Model/{print $2; exit}'); free=$(df -g / | awk 'NR==2{print $4}')
tools=""; for t in ollama lms llama-server python3 node git docker code cursor opencode claude codex dotnet cargo flutter brew xcodebuild; do p=$(command -v $t) && tools="$tools\"$t\":\"$(j "$p")\","; done
apps=""; for n in "LM Studio" Jan GPT4All Ollama Antigravity Xcode; do [ -d "/Applications/$n.app" ] && apps="$apps\"$n\","; done
om=$(curl -s -m 2 http://localhost:11434/api/tags | grep -o '"name":"[^"]*"' | cut -d'"' -f4 | sed 's/.*/"&"/' | paste -sd, -)
lm=$(curl -s -m 2 http://localhost:1234/v1/models | grep -o '"id":"[^"]*"' | cut -d'"' -f4 | sed 's/.*/"&"/' | paste -sd, -)
out="{\"os\":\"$(j "$os")\",\"arch\":\"$arch\",\"cpu\":\"$(j "$cpu")\",\"cores\":$cores,\"ramGB\":$ram,\"gpus\":[\"$(j "$gpu")\"],\"freeDiskGB\":${free:-0},\"tools\":{${tools%,}},\"apps\":[${apps%,}],\"ollamaModels\":[$om],\"lmstudioModels\":[$lm]}"
printf '%s' "$out" | pbcopy; echo; echo "Scan copied. Go back to the planner and paste it."; echo "$out"
