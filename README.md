# ESXi Certificate Checker (PowerCLI)

A professional PowerShell script using **VMware PowerCLI** to audit ESXi
host SSL certificates across your vCenter environment with:

-   ✅ Real-time progress display
-   ✅ Color-coded console output
-   ✅ Certificate expiry detection
-   ✅ Cluster-wise reporting
-   ✅ Automatic CSV export
-   ✅ Customizable expiry threshold

------------------------------------------------------------------------

## 📌 Features

-   Connects to **vCenter Server**
-   Scans all **ESXi hosts**
-   Calculates **days remaining**
-   Flags certificates as:
    -   **Valid**
    -   **Expiring Soon**
    -   **Expired**
-   Exports results to **CSV**
-   Displays clean **progress tracking**

------------------------------------------------------------------------

## 📜 Prerequisites

-   Windows PowerShell 5.1 or later
-   VMware **PowerCLI**
-   Network access to vCenter

Install PowerCLI if missing:

``` powershell
Install-Module VMware.PowerCLI -Scope CurrentUser
```

------------------------------------------------------------------------

## ⚙️ Configuration

Edit these values inside the script:

``` powershell
$csvOutputPath = "C:\temp\ESXi_Cert_Report.csv"
$expiryThresholdDays = 30
```

------------------------------------------------------------------------

## 🚀 Usage

1.  Open PowerShell
2.  Connect to vCenter

``` powershell
Connect-VIServer vcsa.domain.local
```

3.  Run the script

``` powershell
.\ESXi-Certificate-Checker.ps1
```

4.  CSV report will be generated at the configured path

------------------------------------------------------------------------

## 📊 Output Fields

  Field                Description
  -------------------- ---------------------------------
  VMHost               ESXi Hostname
  Cluster              Parent Cluster Name
  CertificateIssuer    Certificate Issuer
  CertificateSubject   Certificate Subject
  CertExpiration       Certificate Expiry Date
  DaysLeft             Days remaining
  CertStatus           Valid / Expiring Soon / Expired

------------------------------------------------------------------------

## 🔐 Security

-   Read-only operation
-   No configuration changes performed
-   Safe for production environments

------------------------------------------------------------------------

## ✅ Supported Platforms

-   vCenter 6.7, 7.x, 8.x
-   ESXi 6.7+

------------------------------------------------------------------------

## 🧑‍💻 Author

Created for VMware Administrators to automate certificate compliance.

------------------------------------------------------------------------

## 📄 License

MIT License

Enjoy and feel free to contribute!
