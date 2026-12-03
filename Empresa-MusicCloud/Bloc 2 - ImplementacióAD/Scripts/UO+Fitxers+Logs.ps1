
param(
    [string]$fitxer = "Dades\uo_a_crear.csv"
)

Import-Module ActiveDirectory

$logs = "Logs\crear_ou_multiples_fitxer"
$ruta_per_defecte = "OU=UO_MusicCloud,DC=musiccloud,DC=local"

function inicialitzar_logs {
    New-Item -ItemType Directory -Path $logs -Force | Out-Null

    foreach ($ext in @("log", "warn", "err")) {
        $fitxer_log = Join-Path $logs "crear_ou.$ext"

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
            "$data [INFO] $missatge" | Out-File "$logs\crear_ou.log" -Append
        }
        "WARN" {
            Write-Warning "$data [WARN] $missatge"
            "$data [WARN] $missatge" | Out-File "$logs\crear_ou.warn" -Append
        }

        "ERR" {
            Write-Error "$data [ERR] $missatge" -ErrorAction Continue
            "$data [ERR] $missatge" | Out-File "$logs\crear_ou.err" -Append
        }
    }
}


function comprovar_fitxer {
    if (-not (Test-Path $fitxer)) {
        registrar_log "ERR" "No existeix el fitxer $fitxer"
        return $false
    }
    
    return $true
}

    function comprovar_ruta {
        param(
            $ruta
        )

        if (-not (Get-ADObject -Identity $ruta -ErrorAction SilentlyContinue)) {
            registrar_log "WARN" "La ruta $ruta no existeix. S'utilitza la ruta per defecte."
            $ruta = $ruta_per_defecte
        }
        return $ruta
    }

    function comprovar_ou {  
        param(
            $nom,
            $ruta
        )  
        $identitat = "OU=$nom,$ruta"

        try {
            Get-ADOrganizationalUnit -Identity $identitat -ErrorAction Stop | Out-Null
            registrar_log "WARN" "L'OU $nom ja existeix."
            return $true
        }

        catch {
            if ($_.Exception -is [Microsoft.ActiveDirectory.Management.ADIdentityNotFoundException]) {
                return $false
            }
            else {
                registrar_log "ERR" "Error comprovant l'OU $nom : $_"
                return $true
            }
        }
    }
    

    function crear_ou {
        param(
            $nom,
            $ruta
        )
        try {
            New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop
            registrar_log "INFO" "OU $nom creada a $ruta"
        }
        catch {
            registrar_log "ERR" "$_"
        }
    }

function processar_csv {
    foreach ($fila in (Import-Csv $fitxer)) {

        $nom = $fila.UO
        $ruta = $fila.RUTA

        $ruta = comprovar_ruta $ruta

        if (-not (comprovar_ou $nom $ruta)) {
            crear_ou $nom $ruta
        }
    }
}


function executar_script {
    inicialitzar_logs

    if (-not (comprovar_fitxer)) {
        return
    }

    processar_csv

    registrar_log "INFO" "Final de l'execució"
}

executar_script
