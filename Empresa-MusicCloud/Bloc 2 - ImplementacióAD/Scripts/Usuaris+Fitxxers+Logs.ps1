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
            "$data [INFO] $missatge" | Out-File "$logs\crear_usuaris.log" -Append
        }
        "WARN" {
            "$data [WARN] $missatge" | Out-File "$logs\crear_usuaris.warn" -Append
        }
        "ERR" {
            "$data [ERR] $missatge" | Out-File "$logs\crear_usuaris.err" -Append
        }
    }

}


function comprovar_fitxer{
    if (-not (Test-Path $fitxer -PathType Leaf)) {
        registrar_log "ERR" "No existeix el fitxer $fitxer"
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
        registrar_log "WARN" "No s'ha pogut validar la ruta $ruta. S'utilitza la ruta per defecte."
        return $ruta_usuaris
    }
}


function comprovar_usuari {
    param(
        $nom
    )
    try {
        if (Get-ADUser -Filter "Name -eq '$nom'" -ErrorAction Stop) {
            registrar_log "WARN" "L'usuari $nom ja existeix."
            return $true
        }

        return $false
    }
    catch {
        registrar_log "ERR" "Error comprovant l'usuari $nom. $_"
        return $true
    }
}

function crear_usuari {
    param(
        $nom,
        $ruta
    )

    try {
        New-ADUser -Name $nom -Path $ruta -ErrorAction Stop
        registrar_log "INFO" "Usuari $nom creat correctament a $ruta."
    }

    catch {
        registrar_log "ERR" "No s'ha pogut crear l'usuari $nom. $_"
    }
}


function processar_csv {
    try {
        $dades = Import-Csv $fitxer -ErrorAction Stop
    }
    catch {
        registrar_log "ERR" "No s'ha pogut llegir el fitxer $fitxer. $_"
        return
    }

    foreach ($fila in $dades) {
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
    
    registrar_log "INFO" "Final de l'execucio."
}

executar_script

