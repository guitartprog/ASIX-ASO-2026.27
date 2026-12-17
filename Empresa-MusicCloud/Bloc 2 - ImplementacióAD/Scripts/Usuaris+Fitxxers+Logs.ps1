param(
    [string]$fitxer = "Dades\usuaris_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_usuaris = "CN=Users,DC=musiccloud,DC=local"
$logs = "Logs\usuaris"

function inicialitzar_logs {

    New-Item -ItemType Directory -Path $logs -Force | Out-Null

    foreach ($ext in @("log", "warn", "err")) {
        $fitxer_log = "$logs\crear_usuaris.$ext"

        if (-not (Test-Path $fitxer_log)) {
            New-Item -ItemType File -Path $fitxer_log | Out-Null
        }
    }
}

function registrar_log {
    param(
        $nivell,
        $missatge
    )

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"


    switch ($nivell) {
        "INFO" {
            Write-Information "$data [INFO] $missatge" -InformationAction Continue
            "$data [INFO] $missatge" | Out-File "$logs\crear_usuaris.log" -Append
        }
        "WARN" {
            Write-Warning "$data [WARN] $missatge"
            "$data [WARN] $missatge" | Out-File "$logs\crear_usuaris.warn" -Append
        }
        "ERR" {
            Write-Error "$data [ERR] $missatge" -ErrorAction Continue
            "$data [ERR] $missatge" | Out-File "$logs\crear_usuaris.err" -Append
        }
    }

}


function comprovar_fitxer{
    if (-not (Test-Path $fitxer -PathType Leaf)) {
        return $false
    }

    return $true
}

function comprovar_ruta{
    param(
        $ruta
    )

    try {
        Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
        return $ruta
    }
    catch {
        return $ruta_usuaris
    }
}


function comprovar_usuari {
    param(
        $nom
    )

    if (Get-ADUser -Filter "Name -eq '$nom'" -ErrorAction SilentlyContinue) {
        return $true
    }

    return $false
}

function crear_usuari {
    param(
        $nom,
        $ruta
    )

    New-ADUser -Name $nom -Path $ruta
}


function processar_csv {
    foreach ($fila in (Import-Csv $fitxer)) {
        $nom = $fila.NOM
        $ruta = $fila.RUTA

        $ruta = comprovar_ruta $ruta


        if (-not (comprovar_usuari $nom)) {
            crear_usuari $nom $ruta
        }

    }
}

function executar_script {

    inicialitzar_logs

    if (-not (comprovar_fitxer)) {
        return
    }

    processar_csv
}

executar_script

registrar_log "INFO" "Prova de missatge informatiu."
registrar_log "WARN" "Prova de missatge d'advertencia."
registrar_log "ERR" "Prova de missatge d'error."