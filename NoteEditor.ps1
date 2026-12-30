# NoteEditor.ps1
# Opens a borderless, real multi-line text box centered on the screen,
# loads Note.txt into it, and saves back to Note.txt when it loses focus.
# No dependency on finding/matching the Rainmeter window - just centers itself.
# Uses only what ships with Windows (PowerShell + .NET WinForms).

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# --- Adjust these to change the editor's look/size ---
$NoteWidth   = 250
$NoteHeight  = 220
$NoteColor   = [System.Drawing.Color]::FromArgb(255, 247, 153)

$notePath = Join-Path $PSScriptRoot "Note.txt"

# --- Build the overlay, centered on the working area of the screen the mouse is on ---
$form = New-Object System.Windows.Forms.Form
$form.FormBorderStyle = 'None'
$form.TopMost = $true
$form.ShowInTaskbar = $false
$form.StartPosition = 'CenterScreen'
$form.Size = New-Object System.Drawing.Size($NoteWidth, $NoteHeight)
$form.BackColor = $NoteColor

$textBox = New-Object System.Windows.Forms.TextBox
$textBox.Multiline = $true
$textBox.Dock = 'Fill'
$textBox.BorderStyle = 'None'
$textBox.BackColor = $NoteColor
$textBox.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$textBox.Font = New-Object System.Drawing.Font("Segoe Print", 11)
$textBox.ScrollBars = 'Vertical'
$textBox.AcceptsReturn = $true

if (Test-Path $notePath) {
    $textBox.Text = Get-Content -Path $notePath -Raw -ErrorAction SilentlyContinue
}

$form.Controls.Add($textBox)

$saveAndClose = {
    Set-Content -Path $notePath -Value $textBox.Text -NoNewline
    $form.Close()
}
$form.add_Deactivate($saveAndClose)

$form.Add_Shown({ $textBox.Focus() })
[System.Windows.Forms.Application]::Run($form)