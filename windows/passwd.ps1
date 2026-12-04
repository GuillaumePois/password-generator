# Password Generator v1.0 - PowerShell Edition
# Compatible Windows PowerShell 5.1 / PowerShell 7

$ErrorActionPreference = 'Stop'
$Rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()

function Random-Index {
    param([int]$Maximum)

    if ($Maximum -le 0) { throw 'Invalid maximum' }

    $octets = New-Object byte[] 4
    $limite = 4294967296L - (4294967296L % $Maximum)

    do {
        $Rng.GetBytes($octets)
        $nombre = [long][BitConverter]::ToUInt32($octets, 0)
    } while ($nombre -ge $limite)

    return [int]($nombre % $Maximum)
}

function Generer-Chaine {
    param([string]$String, [int]$NombreRepetitions)

    if ([string]::IsNullOrEmpty($String)) {
        throw 'Empty alphabet'
    }

    $resultat = ''
    for ($i = 0; $i -lt $NombreRepetitions; $i++) {
        $index = Random-Index $String.Length
        $resultat += $String[$index]
    }
    return $resultat
}

function Generer-Password {
    param([int]$Longueur)

    $nombreCaractere = [int][Math]::Floor($Longueur / 8)
    $reste = $Longueur - ($nombreCaractere * 7)

    $alphabets = @(
        'abcdefghijklmnopqrstuvwxyz'
        'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
        '0123456789'
        'àâäæçéèêëîïôœùûüÿáíóúñöãõìòğışāēīōūǎăơưảạấầẩẫậắằẳẵặẻẽẹếềểễệỉĩịỏọốồổỗộớờởỡợủũụứừửữựýỳỷỹỵ'
        'ÀÂÄÆÇÉÈÊËÎÏÔŒÙÛÜŸÁÍÓÚÑĀĒĪŌŪÖẞÃÕÌÒĞİŞǍĂƠƯẢẠẤẦẨẪẬẮẰẲẴẶẺẼẸẾỀỂỄỆỈĨỊỎỌỐỒỔỖỘỚỜỞỠỢỦŨỤỨỪỬỮỰÝỲỶỸỴ'
        'абвгдеёжзийклмнопрстуфхцчшщъыьэюяґєіїђјљњћџәғқңөұүһαβγδεζηθικλμνξοπρστυφχψω'
        'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯҐЄІЇЂЈЉЊЋЏӘҒҚҢӨҰҮҺΑΒΓΔΕΖΗΘΙΚΛΜΝΞΟΠΡΣΤΥΦΧΨΩ'
    )
    $symboles = '!@#$%^&*()-_+=[]{}:;,.?/<>|~€£¥¢§©®°µ±×÷‰∞≠≤≥√∑∏∫∂∆∇∈∉∩∪≈≡¬'

    $melange = ''
    foreach ($alphabet in $alphabets) {
        $melange += Generer-Chaine $alphabet $nombreCaractere
    }
    $melange += Generer-Chaine $symboles $reste

    # Melange Fisher-Yates cryptographiquement securise
    $chars = $melange.ToCharArray()
    for ($i = $chars.Length - 1; $i -gt 0; $i--) {
        $j = Random-Index ($i + 1)
        $temp = $chars[$i]
        $chars[$i] = $chars[$j]
        $chars[$j] = $temp
    }
    return (-join $chars)
}

function Affichage {
    Clear-Host
    $easy = Generer-Password $pwdEasy
    $medium = Generer-Password $pwdMedium
    $secure = Generer-Password $pwdSecure

    Write-Host ''
    Write-Host '╔════════════════════════════════════════════════════════════╗' -ForegroundColor Cyan
    Write-Host '║                  PASSWORD GENERATOR  v1.0                  ║' -ForegroundColor Cyan
    Write-Host '╚════════════════════════════════════════════════════════════╝' -ForegroundColor Cyan
    Write-Host '   Password length 10/15 Easy - 20/25 Medium - 30/35 Secure' -ForegroundColor Cyan
    Write-Host ''
    Write-Host "$($easy.Length) PASSWORD EASY   : " -ForegroundColor Green -NoNewline
    Write-Host $easy -ForegroundColor White
    Write-Host ''
    Write-Host "$($medium.Length) PASSWORD MEDIUM : " -ForegroundColor Yellow -NoNewline
    Write-Host $medium -ForegroundColor White
    Write-Host ''
    Write-Host "$($secure.Length) PASSWORD SECURE : " -ForegroundColor Red -NoNewline
    Write-Host $secure -ForegroundColor White
    Write-Host ''
    Write-Host '══════════════════════════════════════════════════════════════' -ForegroundColor Cyan
    Write-Host '[R] Regenerate                                        [Q] Quit'
    Write-Host ''
}

function Restaurer-Terminal {

    $ESC = [char]27
    $BEL = [char]7

    [Console]::Write("${ESC}]110${BEL}")
    [Console]::Write("${ESC}]111${BEL}")

    [Console]::BackgroundColor = $ancienFond
    [Console]::ForegroundColor = $ancienTexte
    [Console]::OutputEncoding = $ancienEncodage

    Clear-Host
}

$ancienFond = [Console]::BackgroundColor
$ancienTexte = [Console]::ForegroundColor
$ancienEncodage = [Console]::OutputEncoding

try {
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    #[Console]::BackgroundColor = 'DarkBlue'
    $ESC = [char]27
    $BEL = [char]7
    [Console]::Write("${ESC}]11;#0D1B2A${BEL}")
    [Console]::Write("${ESC}]10;#FFFFFF${BEL}")
    [Console]::ForegroundColor = 'White'

    # Longueurs aleatoires fixees au lancement, comme en Bash
    $pwdEasy = 10 + (Random-Index 6)
    $pwdMedium = 20 + (Random-Index 6)
    $pwdSecure = 30 + (Random-Index 6)

    do {
        Affichage
        do {
            $choix = [Console]::ReadKey($true).Key
        } while ($choix -notin @('R', 'Q'))
    } while ($choix -ne 'Q')
}
finally {
    $Rng.Dispose()
    Restaurer-Terminal
}
