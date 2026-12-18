<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-real-estate-transfer-tax-fees.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-real-estate-transfer-tax-fees'
)

$ErrorActionPreference = 'Stop'
$SkillId = '329'
$SkillSlug = 'reb-real-estate-transfer-tax-fees'
$RepoUrl = 'https://github.com/vbc-official/reb-real-estate-transfer-tax-fees.git'

$RequiredInputs = @(
    @{ Field = 'Hình thức giao dịch'; Detail = 'Chuyển nhượng mua bán, tặng cho hay thừa kế; mối quan hệ huyết thống/hôn nhân giữa các bên (nếu có).' },
    @{ Field = 'Giá trị giao dịch và bảng giá đất'; Detail = 'Giá ghi trên hợp đồng công chứng, diện tích đất, diện tích sàn nhà ở, cấp nhà và bảng giá đất do UBND cấp tỉnh ban hành.' },
    @{ Field = 'Tình trạng sở hữu nhà đất của bên bán'; Detail = 'Xác nhận bên bán có duy nhất 01 nhà ở/quyền sử dụng đất ở tại Việt Nam và thời gian sở hữu từ 183 ngày trở lên hay không.' },
    @{ Field = 'Thỏa thuận phân chia thuế phí'; Detail = 'Thỏa thuận trong hợp đồng về bên chịu thuế TNCN, lệ phí trước bạ, phí công chứng và phí thẩm định.' }
)
$Checklist = @(
    'Bảng dự toán chi tiết Thuế TNCN, Lệ phí trước bạ, Phí công chứng và Phí sang tên.',
    'Bộ tờ khai thuế mẫu 03/BĐS-TNCN và 01/LPTB đã điền đầy đủ thông tin.',
    'Checklist hồ sơ chứng minh miễn thuế/miễn lệ phí (nếu thuộc diện miễn).',
    'Lộ trình 4 bước nộp hồ sơ, đóng thuế và nhận Giấy chứng nhận mới.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tính thuế TNCN, lệ phí trước bạ và phí công chứng khi sang tên BĐS'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
