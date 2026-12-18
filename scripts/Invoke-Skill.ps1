<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-ghg-inventory-scope-1-2-3.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-ghg-inventory-scope-1-2-3'
)

$ErrorActionPreference = 'Stop'
$SkillId = '390'
$SkillSlug = 'agr-ghg-inventory-scope-1-2-3'
$RepoUrl = 'https://github.com/vbc-official/agr-ghg-inventory-scope-1-2-3.git'

$RequiredInputs = @(
    @{ Field = 'Ranh giới tổ chức & năm cơ sở'; Detail = 'Sơ đồ các nhà máy, trang trại, văn phòng thuộc quyền kiểm soát hoạt động hoặc kiểm soát tài chính; chọn năm cơ sở (Base Year).' },
    @{ Field = 'Dữ liệu Scope 1 (Trực tiếp)'; Detail = 'Hóa đơn nhiên liệu đốt cố định (than, dầu DO/FO, gas LPG, củi/biomass), nhiên liệu xe công ty (xăng, dầu diesel), lượng nạp bổ sung môi chất lạnh (R22, R410A, R134a), lượng phân bón/nước thải xử lý kỵ khí.' },
    @{ Field = 'Dữ liệu Scope 2 (Gián tiếp năng lượng)'; Detail = 'Hóa đơn tiền điện lưới quốc gia (kWh) hàng tháng của tất cả đồng hồ điện và lượng hơi nóng/khí nén mua ngoài (nếu có).' },
    @{ Field = 'Dữ liệu Scope 3 (Chuỗi giá trị)'; Detail = 'Dữ liệu nguyên vật liệu mua vào, vận tải thuê ngoài (tấn-km), xử lý chất thải rắn, đi lại nhân viên và sử dụng/thải bỏ sản phẩm (tùy mức độ trọng yếu).' }
)
$Checklist = @(
    'Bảng tính Kiểm kê KNK (GHG Calculation Workbook) tách rõ Scope 1, Scope 2 và các hạng mục Scope 3 trọng yếu',
    'Báo cáo Kiểm kê khí nhà kính chuẩn ISO 14064-1:2018 / Nghị định 06/2022/NĐ-CP',
    'Bảng tổng hợp Hệ số phát thải (EF) và GWP kèm nguồn trích dẫn chính thức',
    'Checklist hồ sơ minh chứng (Activity Data Evidence) phục vụ thẩm định bên thứ ba'
)

$WorkflowSteps = @(
    @{ Step = 'Xác định ranh giới tổ chức (Organizational) và ranh giới báo cáo (Reporting)'; Actions = @('Lựa chọn phương pháp hợp nhất ranh giới tổ chức: Kiểm soát hoạt động (Operational Control - phổ biến nhất) hoặc Tỷ lệ vốn góp (Equity Share).', 'Phân loại nguồn phát thải theo 3 Scope (GHG Protocol) hoặc 6 Danh mục (Category 1-6 theo ISO 14064-1:2018) và lập tiêu chí đánh giá tính trọng yếu cho phát thải gián tiếp Scope 3.') },
    @{ Step = 'Thu thập Dữ liệu hoạt động (Activity Data - AD) và kiểm soát chất lượng'; Actions = @('Thu thập hóa đơn, phiếu xuất kho nhiên liệu, hóa đơn điện, biên bản nạp gas máy lạnh và nhật ký vận hành lò hơi/hệ thống xử lý nước thải trong đủ 12 tháng.', 'Quy đổi toàn bộ dữ liệu về đơn vị chuẩn (lít, kg, tấn, kWh, m3) và gắn mã mức độ tin cậy của dữ liệu (hóa đơn đo đếm trực tiếp hay ước tính).') },
    @{ Step = 'Tra cứu Hệ số phát thải (Emission Factor - EF) và tính toán CO2tđ'; Actions = @('Áp dụng hệ số phát thải lưới điện Việt Nam mới nhất do Bộ TN&MT công bố (tấn CO2/MWh) cho Scope 2, và hệ số IPCC 2006/2019 (hoặc Quyết định 2626/QĐ-BTNMT) cho nhiên liệu đốt Scope 1.', 'Áp dụng chỉ số Tiềm năng nóng lên toàn cầu (GWP - Global Warming Potential) từ báo cáo AR5 hoặc AR6 của IPCC để quy đổi CH4, N2O và các khí HFCs sang tấn CO2 tương đương (tCO2e).') },
    @{ Step = 'Đánh giá độ không chắc chắn (Uncertainty) và xử lý phát thải sinh học'; Actions = @('Tách riêng phần phát thải CO2 từ đốt sinh khối/biomass (trấu, mùn cưa, củi) để báo cáo ở mục riêng (Biogenic CO2) theo ISO 14064-1, chỉ tính CH4 và N2O từ đốt sinh khối vào tổng Scope 1.', 'Đánh giá sai số của thiết bị đo và hệ số phát thải để tính độ không chắc chắn tổng thể của báo cáo.') },
    @{ Step = 'Lập Báo cáo kiểm kê KNK và chuẩn bị thẩm định (Verification)'; Actions = @('Soạn Báo cáo kiểm kê KNK theo cấu trúc ISO 14064-1:2018 (hoặc Mẫu 06 Phụ lục II Nghị định 06/2022/NĐ-CP nếu nộp cổng quốc gia).', 'Lưu trữ toàn bộ file Excel tính toán (GHG Inventory Workbook) kèm hóa đơn gốc thành bộ hồ sơ MRV để đơn vị thẩm định độc lập kiểm tra.') }
)
$Rules = @(
    'Công thức cốt lõi: `Phát thải (tCO2e) = Dữ liệu hoạt động (AD) x Hệ số phát thải (EF) x GWP`.',
    'Quy tắc tính Scope 2 (Điện lưới): `tCO2e_Scope2 = Điện năng tiêu thụ (MWh) x Hệ số phát thải lưới điện Việt Nam (tCO2/MWh)` (tham chiếu công bố hàng năm của Cục Biến đổi khí hậu - Bộ TN&MT, khoảng ~0.65 - 0.72 tCO2/MWh tùy năm).',
    'Xử lý đốt sinh khối (Biomass): Theo ISO 14064-1:2018 và GHG Protocol, phát thải CO2 từ đốt nhiên liệu sinh học tái tạo (trấu, viên nén gỗ, biogas) bằng 0 trong tổng Scope 1 (nhưng phải báo cáo riêng dòng Biogenic CO2); phần CH4 và N2O vẫn phải tính vào Scope 1.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thực hiện Kiểm kê khí nhà kính Scope 1, 2, 3 theo ISO 14064-1'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
