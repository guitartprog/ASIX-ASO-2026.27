
param(
    [string]$fitxer = "Dades\grups_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_grups = "OU=UO_Grups,OU=UO_MusicCloud,DC=musiccloud,DC=local"
$logs = "Logs\crear_grups"

function inicialitzar_logs {

    New-Item -ItemType Directory -Path $logs -Force | Out-Null
    foreach ($ext in @("log", "warn", "err")) {
        $fitxer_log = "$logs\crear_grups.$ext"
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
            "$data [INFO] $missatge" | Out-File "$logs\crear_grups.log" -Append
        }
        "WARN" {
            Write-Warning "$data [WARN] $missatge"
            "$data [WARN] $missatge" | Out-File "$logs\crear_grups.warn" -Append
        }
        "ERR" {
            Write-Error "$data [ERR] $missatge" -ErrorAction Continue
            "$data [ERR] $missatge" | Out-File "$logs\crear_grups.err" -Append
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
    param ($ruta)

    try {
        Get-ADOrganizationalUnit -Identity $ruta -ErrorAction Stop
        return $ruta
    }
    catch {
        registrar_log "WARN" "La ruta $ruta no existeix. S'utilitzara la ruta per defecte."
        return $ruta_grups
    }
}

function comprovar_grup {
    param (
        $nom
    )

    if (Get-ADGroup -Filter "Name -eq '$nom'" -ErrorAction SilentlyContinue) {
        Write-Warning "El grup $nom ja existeix."
        "$data [WARN] El grup $nom ja existeix." | Out-File "$logs\crear_grups.warn" -Append
        return $true
    }

    return $false
}


function crear_grup {
    param (
        $nom,
        $ruta
    )

    try {
        New-ADGroup -Name $nom -GroupScope Global -GroupCategory Security -Path $ruta -ErrorAction Stop

        $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        Write-Host "Grup $nom creat correctament."
        "$data [INFO] Grup $nom creat correctament." | Out-File "$logs\crear_grups.log" -Append
        }
    catch {
        $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        Write-Error "No s'ha pogut crear el grup $nom. $_"
        "$data [ERR] No s'ha pogut crear el grup $nom. $_" | Out-File "$logs\crear_grups.err" -Append        
        
            }
}


function processar_grups {
    param (
        $dades
    )
    foreach ($linea in $dades) {
        $nom = $linea.GRUP
        $ruta = $linea.RUTA

        $ruta = comprovar_ruta $ruta

        if (-not (comprovar_grup $nom)) {
            crear_grup $nom $ruta
        }
    }
}

        
function afeigir_membres {
    param (
        $dades
    )
    foreach ($linea in $dades) {
        if ($linea.MEMBRE) {
            TRY {
                ADD-ADGROUPmember -IDENTITY $linea.MEMBRE -MEMBERS $linea.GRUP -ERRORACTION stop
                 registrar_log "INFO" "S'ha afegit $($linia.GRUP) com a membre de $($linia.MEMBRE)."
            }
        
            catch {
                registrar_log "ERR" "No s'ha pogut afegir $($linia.GRUP) a $($linia.MEMBRE). $_"
            }
        }
    }

}        
      
function executar_script {
    inicialitzar_logs

    if (-not (comprovar_fitxer)) {
        return
    }

    $dades = Import-Csv $fitxer

    processar_grups $dades
    afeigir_membres $dades
    registrar_log "INFO" "Final de l'execucio."

}

executar_script

        