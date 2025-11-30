<#
.SYNOPSIS
    Professional ESXi Certificate Checker using PowerCLI

.DESCRIPTION
    This script scans all ESXi hosts connected to a vCenter Server and reports:
    - Certificate issuer
    - Certificate subject
    - Expiry date
    - Remaining validity in days
    - Status (Valid / Expiring Soon / Expired)

    Results are displayed with color-coded console output and exported to CSV.

.PREREQUISITES
    - VMware PowerCLI Module
    - Active vCenter Connection

.AUTHOR
    Gokul
#>

# -----------------------------
# Configuration
# -----------------------------
$csvOutputPath = "C:\temp\ESXi_Cert_Report.csv"
$expiryThresholdDays = 30   # Days to consider as "Expiring Soon"

# -----------------------------
# Validate vCenter Connection
# -----------------------------
if (-not (Get-VMHost -ErrorAction SilentlyContinue)) {
    Write-Host "⚠️ Not connected to any vCenter! Please connect using Connect-VIServer." -ForegroundColor Yellow
    return
}

# -----------------------------
# Get VMHosts and Progress Info
# -----------------------------
$vmHosts = Get-VMHost | Sort-Object Name
$totalHosts = $vmHosts.Count
$counter = 1
$results = @()

Write-Host "`n🔹 Starting ESXi Certificate Scan...`n" -ForegroundColor Cyan

foreach ($esxihost in $vmHosts) {

    Write-Host "[$counter / $totalHosts] Scanning Host: $($esxihost.Name)" -ForegroundColor Cyan

    try {
        $certMgr = Get-View -Id $esxihost.ExtensionData.ConfigManager.CertificateManager -ErrorAction Stop
        $cert = $certMgr.CertificateInfo

        $daysLeft = ($cert.NotAfter - (Get-Date)).Days

        if ($daysLeft -lt 0) {
            $status = "Expired"
            $color = "Red"
        }
        elseif ($daysLeft -le $expiryThresholdDays) {
            $status = "Expiring Soon"
            $color = "Yellow"
        }
        else {
            $status = "Valid"
            $color = "Green"
        }

        Write-Host ("Host: {0} | Expiry: {1} | Days Left: {2} | Status: {3}" -f `
            $esxihost.Name, $cert.NotAfter.ToString("yyyy-MM-dd"), $daysLeft, $status) -ForegroundColor $color

        $results += [PSCustomObject]@{
            VMHost              = $esxihost.Name
            Cluster             = $esxihost.Parent.Name
            CertificateIssuer  = $cert.Issuer
            CertificateSubject = $cert.Subject
            CertExpiration     = $cert.NotAfter
            DaysLeft           = $daysLeft
            CertStatus         = $status
        }
    }
    catch {
        Write-Host "❌ Failed to retrieve certificate for $($esxihost.Name)" -ForegroundColor Red

        $results += [PSCustomObject]@{
            VMHost              = $esxihost.Name
            Cluster             = $esxihost.Parent.Name
            CertificateIssuer  = "N/A"
            CertificateSubject = "N/A"
            CertExpiration     = "N/A"
            DaysLeft           = "N/A"
            CertStatus         = "Error"
        }
    }

    $counter++
}

# -----------------------------
# Export to CSV
# -----------------------------
$results | Export-Csv -Path $csvOutputPath -NoTypeInformation -Force

Write-Host "`n✅ Certificate report successfully exported to:`n$csvOutputPath" -ForegroundColor Green
