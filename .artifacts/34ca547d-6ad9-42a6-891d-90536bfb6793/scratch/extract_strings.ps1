$pdf = Get-ChildItem "C:\Users\Tomer\Downloads" -Filter "*.pdf" | Where-Object { $_.Name -like "*Band*" } | Select-Object -First 1
$outPath = "C:\Users\Tomer\AndroidStudioProjects\BandIt\.artifacts\34ca547d-6ad9-42a6-891d-90536bfb6793\scratch\pdf_strings.txt"

if ($pdf) {
    Write-Host "Found PDF: $($pdf.FullName)"
    $bytes = [System.IO.File]::ReadAllBytes($pdf.FullName)
    [System.IO.File]::WriteAllBytes($outPath, $bytes) # just copy or process

    # Extract strings matching Hebrew characters or readable text
    $text = [System.Text.Encoding]::Default.GetString($bytes)
    [System.IO.File]::WriteAllText($outPath, $text, [System.Text.Encoding]::UTF8)
    Write-Host "Wrote extracted strings"
} else {
    Write-Host "PDF not found"
}
