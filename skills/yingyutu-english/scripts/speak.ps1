# Windows PowerShell 5.1，本机英文语音。语速范围 -10 到 10，0 为正常语速。
[CmdletBinding(PositionalBinding = $false)]
param(
    [string]$Text,
    [string]$InputFile,
    [string]$OutputFile,
    [ValidateRange(-10, 10)]
    [int]$Rate = 0
)

$ErrorActionPreference = 'Stop'
if ($PSBoundParameters.ContainsKey('Text') -eq $PSBoundParameters.ContainsKey('InputFile')) {
    throw '请在 -Text 和 -InputFile 中选择一项提供朗读内容。'
}
if ([IO.Path]::GetExtension($OutputFile) -ne '.wav') {
    throw '请用 -OutputFile 指定扩展名为 .wav 的文件。'
}

# 按调用者的 PowerShell 工作目录解析相对路径，保留文件名中的特殊字符。
$paths = $ExecutionContext.SessionState.Path
$outputPath = $paths.GetUnresolvedProviderPathFromPSPath($OutputFile)
if ([IO.File]::Exists($outputPath)) {
    throw "输出文件已存在，请换一个文件名。$outputPath"
}
if (-not [IO.Directory]::Exists([IO.Path]::GetDirectoryName($outputPath))) {
    throw "请先创建输出目录。$outputPath"
}

if ($PSBoundParameters.ContainsKey('InputFile')) {
    if ([string]::IsNullOrWhiteSpace($InputFile)) { throw '请提供 -InputFile 路径。' }
    $source = $paths.GetUnresolvedProviderPathFromPSPath($InputFile)
    if (-not [IO.File]::Exists($source)) { throw "找不到输入文件。$source" }
    $utf8 = [Text.UTF8Encoding]::new($false, $true)
    try {
        $Text = $utf8.GetString([IO.File]::ReadAllBytes($source)).TrimStart([char]0xFEFF)
    } catch [Text.DecoderFallbackException] {
        throw "请将输入文件保存为 UTF-8 编码。$source"
    }
}
if ([string]::IsNullOrWhiteSpace($Text)) { throw '朗读内容为空，请提供英文句子。' }

Add-Type -AssemblyName System.Speech
$speaker = [System.Speech.Synthesis.SpeechSynthesizer]::new()
try {
    $voice = $speaker.GetInstalledVoices() |
        Where-Object { $_.Enabled -and $_.VoiceInfo.Culture.TwoLetterISOLanguageName -eq 'en' } |
        Select-Object -First 1
    if (-not $voice) { throw '未找到可用的英语语音。请在 Windows 中启用英语语音后重试。' }
    $speaker.SelectVoice($voice.VoiceInfo.Name)
    $speaker.Rate = $Rate

    # CreateNew 在打开文件时再次保证同名文件安全。
    $stream = [IO.File]::Open($outputPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    try {
        $speaker.SetOutputToWaveStream($stream)
        $speaker.Speak($Text)
        $speaker.SetOutputToNull()
    } finally {
        $stream.Dispose()
    }
} finally {
    $speaker.Dispose()
}
$outputPath
