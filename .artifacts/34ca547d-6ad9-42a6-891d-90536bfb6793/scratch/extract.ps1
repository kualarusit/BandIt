$pdf = Get-ChildItem "C:\Users\Tomer\Downloads" -Filter "*.pdf" | Where-Object { $_.Name -like "*Band-It*" } | Select-Object -First 1
$outPath = "C:\Users\Tomer\AndroidStudioProjects\BandIt\.artifacts\34ca547d-6ad9-42a6-891d-90536bfb6793\scratch\pdf_text.txt"

if ($pdf) {
    Write-Host "Found PDF: $($pdf.FullName)"
    try {
        $word = New-Object -ComObject Word.Application
        $word.Visible = $false
        $doc = $word.Documents.Open($pdf.FullName)
        $text = $doc.Content.Text
        $doc.Close(0)
        $word.Quit()
        [System.IO.File]::WriteAllText($outPath, $text, [System.Text.Encoding]::UTF8)
        Write-Host "EXTRACTED_SUCCESS"
    } catch {
        Write-Host "ERROR: $_"
    }
} else {
    Write-Host "PDF not found"
}
