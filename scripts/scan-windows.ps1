# Read-only hardware and local AI scan for the App build planner. Changes nothing.
$o=[ordered]@{}; $cs=Get-CimInstance Win32_ComputerSystem; $os=Get-CimInstance Win32_OperatingSystem; $cpu=Get-CimInstance Win32_Processor | Select-Object -First 1
$o.os="$($os.Caption) $($os.Version)"; $o.arch=$env:PROCESSOR_ARCHITECTURE; $o.cpu=$cpu.Name.Trim(); $o.cores=$cpu.NumberOfLogicalProcessors
$o.ramGB=[math]::Round($cs.TotalPhysicalMemory/1GB); $o.gpus=@(Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name })
if (Get-Command nvidia-smi -ErrorAction SilentlyContinue) { $o.nvidia=(nvidia-smi --query-gpu=name,memory.total --format=csv,noheader) -join '; ' }
$o.freeDiskGB=[math]::Round((Get-PSDrive C).Free/1GB)
$t=[ordered]@{}; foreach($n in 'ollama','lms','llama-server','python','node','git','docker','code','cursor','opencode','claude','codex','dotnet','cargo','flutter','winget'){ $c=Get-Command $n -ErrorAction SilentlyContinue | Select-Object -First 1; if($c){ $t[$n]=$c.Source } }; $o.tools=$t
$a=@(); foreach($p in "$env:LOCALAPPDATA\Programs","$env:ProgramFiles","$env:LOCALAPPDATA"){ foreach($n in 'LM Studio','Jan','GPT4All','Ollama','Antigravity'){ if(Test-Path (Join-Path $p $n)){ $a+=$n } } }; $o.apps=@($a | Select-Object -Unique)
try { $o.ollamaModels=@((Invoke-RestMethod http://localhost:11434/api/tags -TimeoutSec 2).models.name) } catch { $o.ollamaModels=@() }
try { $o.lmstudioModels=@((Invoke-RestMethod http://localhost:1234/v1/models -TimeoutSec 2).data.id) } catch { $o.lmstudioModels=@() }
$j=$o | ConvertTo-Json -Depth 4 -Compress; Set-Clipboard -Value $j; Write-Host "`nScan copied. Go back to the planner and paste it.`n" -ForegroundColor Green; $j
